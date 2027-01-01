""" The dialogues of the lobby: a box above the hotbar that only its player sees, in their language, drawn again every tick.

A right click on the character opens it, shows the whole text at once, then turns the page. The mouse wheel goes from one choice to the other.
Scores of a player in {ns}.npc.*: `page` (from 1, over all the characters), `tick` since it opened, `length` until its text is over,
`start` of what the box is doing, a game time modulo CLOCK_TICKS.
"""
# Imports
import math
import random
from itertools import count

from stewbeet import JsonDict, Mem, write_function

from ....resource_pack.dialogue.layout import (
	ARROW,
	BLINK,
	BOX,
	CLOCK_TICKS,
	CLOSE_TICKS,
	FACE,
	LOOP_TICKS,
	OPEN_TICKS,
	ROWS,
	STILL,
	TALK,
	TURN_TICKS,
	Motion,
)
from ...competitive.texts import LANGS
from .box import Row, actionbar, choice_rows, dumps, on_tick, picture, still_box, stored, text_rows, wrap
from .definitions import NPCS, Npc, Page

# Constants
SPEED: float = 1.5
""" Letters written in a tick. """
SPEAK_TICKS: int = 8
""" Between the end of the opening and the first letter. """
REST_TICKS: int = 4
""" Between the last letter and the arrow or the choices. """

NEAR: int = 6
FAR: int = 16
""" Blocks from the character at which the box closes, then vanishes at once: the player was taken somewhere else. """
HOLD_TICKS: int = 6
""" A held button clicks every 4 ticks, which counts as one click until it is released this long. """

VOICE_PITCHES: tuple[float, ...] = (0.75, 0.84, 0.89, 1.0)
SCORES: tuple[str, ...] = ("page", "tick", "length", "start", "choice", "slot", "hold")


# Functions
def write_talks() -> None:
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:lobby/npc"
	pages = count(1)
	for npc in NPCS:
		numbers: dict[str, int] = {page.name: next(pages) for page in npc.pages}
		closing: int = next(pages)
		write_dialogue(npc, numbers, closing)
		write_function(f"{path}/talks", f"""
execute positioned {npc.position} as @a[scores={{{ns}.npc.page={numbers[npc.pages[0].name]}..{closing}}}] run function {path}/{npc.key}/talk
""")

	# What the box does, coloured for each moment it can have started at
	moments: list[JsonDict] = [
		{motion.name.lower(): {"text": BOX.text(0), "color": motion.color(start)} for motion in (Motion.OPEN, Motion.TURN, Motion.CLOSE)}
		for start in range(CLOCK_TICKS)
	]
	objectives: str = "\n".join(f"scoreboard objectives add {ns}.npc.{score} dummy" for score in SCORES)
	write_function(f"{ns}:load", f"""
# Dialogues of the lobby
{objectives}
scoreboard players set #npc_loop {ns}.data {LOOP_TICKS}
scoreboard players set #npc_clock {ns}.data {CLOCK_TICKS}
data modify storage {ns}:npc moments set value {dumps(moments)}
""")

	# /talk/advance
	write_function(f"{path}/talk/advance", f"""
scoreboard players add @s {ns}.npc.tick 1
execute if score @s {ns}.npc.hold matches 1.. run scoreboard players remove @s {ns}.npc.hold 1

# Eyes closed for a moment, twice in a loop
execute store result score #blink {ns}.data run time query gametime
scoreboard players operation #blink {ns}.data %= #npc_loop {ns}.data
data modify storage {ns}:npc face set value "{FACE.text(STILL)}"
execute if score #blink {ns}.data matches 40..42 run data modify storage {ns}:npc face set value "{FACE.text(BLINK)}"
execute if score #blink {ns}.data matches 118..120 run data modify storage {ns}:npc face set value "{FACE.text(BLINK)}"

# What the box does, since when
execute store result storage {ns}:npc start int 1 run scoreboard players get @s {ns}.npc.start
execute if score @s {ns}.npc.tick matches ..{TURN_TICKS} run function {path}/talk/read_moment with storage {ns}:npc
""")
	write_function(f"{path}/talk/read_moment", f"$data modify storage {ns}:npc now set from storage {ns}:npc moments[$(start)]")

	# /talk/start
	write_function(f"{path}/talk/start", f"""
scoreboard players set @s {ns}.npc.tick -1
execute store result score @s {ns}.npc.start run time query gametime
scoreboard players operation @s {ns}.npc.start %= #npc_clock {ns}.data
""")

	# /talk/turn
	write_function(f"{path}/talk/turn", f"""
function {path}/talk/start
scoreboard players set @s {ns}.npc.choice 0
playsound ui.button.click ambient @s ~ ~ ~ 0.25 1.6
playsound block.respawn_anchor.charge ambient @s ~ ~ ~ 0.3 1.2
""")

	# /talk/choose, any move of the wheel goes to the other choice, once they are both shown
	write_function(f"{path}/talk/choose", f"""
execute store result score #slot {ns}.data run data get entity @s SelectedItemSlot
execute if score @s {ns}.npc.tick <= @s {ns}.npc.length run scoreboard players operation @s {ns}.npc.slot = #slot {ns}.data
execute if score #slot {ns}.data = @s {ns}.npc.slot run return 0
scoreboard players operation @s {ns}.npc.slot = #slot {ns}.data
scoreboard players add @s {ns}.npc.choice 1
execute if score @s {ns}.npc.choice matches 2.. run scoreboard players set @s {ns}.npc.choice 0
playsound ui.button.click ambient @s ~ ~ ~ 0.2 2
""")

	# /talk/stop
	write_function(f"{path}/talk/stop", f"""
scoreboard players set @s {ns}.npc.page 0
scoreboard players set @s {ns}.npc.hold 0
title @s actionbar ""
""")


def write_dialogue(npc: Npc, numbers: dict[str, int], closing: int) -> None:
	""" Write the functions of a character: talk (every tick, as a player who talks to them), on_right_click, and those of each page.

	Args:
		numbers: Score of each page.
		closing: Score of the box that goes away.
	"""
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:lobby/npc/{npc.key}"
	page_is: str = f"execute if score @s {ns}.npc.page matches"
	first: Page = npc.pages[0]
	talking: str = f"{numbers[first.name]}..{closing - 1}"

	shown: str = "\n".join(
		f"{page_is} {numbers[page.name]} if score @s {ns}.lang matches {lang} run return run function {path}/{page.name}/{LANGS[lang]}"
		for page in npc.pages for lang in range(len(LANGS))
	)
	write_function(f"{path}/talk", f"""
execute unless entity @s[distance=..{FAR}] run return run function {ns}:lobby/npc/talk/stop
execute unless entity @s[distance=..{NEAR}] unless score @s {ns}.npc.page matches {closing} run function {path}/close
function {ns}:lobby/npc/talk/advance
{shown}
function {path}/closing
""")

	answers: str = "\n".join(
		f"{page_is} {numbers[page.name]}{condition} run return run function {path}/{f'{target}/open' if target else 'close'}"
		for page in npc.pages
		for condition, target in (
			[(f" if score @s {ns}.npc.choice matches {index}", choice.leads_to) for index, choice in enumerate(page.choices)] or [("", page.leads_to)]
		)
	)
	write_function(f"{path}/on_right_click", f"""
execute if score @s {ns}.npc.hold matches 1.. run return run scoreboard players set @s {ns}.npc.hold {HOLD_TICKS}
scoreboard players set @s {ns}.npc.hold {HOLD_TICKS}

# In the middle of a dialogue: the whole text, then the next page
execute unless score @s {ns}.npc.page matches {talking} run return run function {path}/begin
execute if score @s {ns}.npc.tick < @s {ns}.npc.length run return run scoreboard players operation @s {ns}.npc.tick = @s {ns}.npc.length
{answers}
""")
	write_function(f"{path}/begin", f"""
function {path}/{first.name}/open
scoreboard players set @s {ns}.npc.tick {-OPEN_TICKS - SPEAK_TICKS - 1}
advancement grant @s only {ns}:visible/105

playsound entity.villager.ambient ambient @s ~ ~ ~
playsound entity.breeze.slide ambient @s ~ ~ ~ 0.35 1.5
""")

	write_function(f"{path}/close", f"""
scoreboard players set @s {ns}.npc.page {closing}
function {ns}:lobby/npc/talk/start
playsound entity.enderman.teleport ambient @s ~ ~ ~ 0.3 1.2
""")
	write_function(f"{path}/closing", f"""
execute if score @s {ns}.npc.tick matches ..{CLOSE_TICKS} run return run {actionbar(stored(npc.key, "now.close"))}
execute if score @s {ns}.npc.hold matches 0 run return run function {ns}:lobby/npc/talk/stop
title @s actionbar ""
""")
	for page in npc.pages:
		write_page(npc, page, numbers[page.name])


def write_page(npc: Npc, page: Page, number: int) -> None:
	""" Write <page>/open, and what it draws in each language. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:lobby/npc/{npc.key}/{page.name}"
	lengths: list[str] = []
	for lang, words in enumerate(page.texts):
		rows: list[Row] = wrap(words, ROWS - len(page.choices))
		length: int = max(math.ceil(sum(map(len, rows)) / SPEED) + REST_TICKS, TURN_TICKS)
		lengths.append(f"execute if score @s {ns}.lang matches {lang} run scoreboard players set @s {ns}.npc.length {length}")

		write_function(f"{path}/{LANGS[lang]}", "\n".join((
			*([f"execute if score @s {ns}.npc.tick matches ..-1 run return run {actionbar(stored(npc.key, 'now.open'))}"] if page is npc.pages[0] else []),
			*writing(npc, page, rows, length),
			*written(npc, page, rows, lang),
		)))

	write_function(f"{path}/open", f"""
scoreboard players set @s {ns}.npc.page {number}
{"\n".join(lengths)}
function {ns}:lobby/npc/talk/turn
""")


def writing(npc: Npc, page: Page, rows: list[Row], length: int) -> list[str]:
	""" The page while its text comes letter after letter, one line a tick and one a note of the voice. """
	letters: str = "".join(letter for row in rows for letter, _ in row)
	voice: random.Random = random.Random(letters)
	lines: list[str] = []
	for tick in range(length):
		shown: int = math.ceil(tick * SPEED)
		talking: bool = 0 < shown < len(letters)
		if talking and tick % 2 and letters[shown - 1].isalnum():
			note: str = f"playsound block.note_block.bit ambient @s ~ ~ ~ 0.2 {voice.choice(VOICE_PITCHES)}"
			lines.append(f"execute if score @s {Mem.ctx.project_id}.npc.tick matches {tick} run {note}")

		lines.append(on_tick(tick, actionbar(
			stored(npc.key, "now.turn") if tick < TURN_TICKS and page is not npc.pages[0] else picture(npc.key, BOX, motion=Motion.REST),
			picture(npc.key, FACE, TALK if tick % 6 < 3 else STILL, Motion.NOD) if talking else stored(npc.key, "face"),
			*text_rows(rows, shown),
		)))
	return lines


def written(npc: Npc, page: Page, rows: list[Row], lang: int) -> list[str]:
	""" The page once its whole text is there, with what the player can do. """
	ns: str = Mem.ctx.project_id
	box: list[JsonDict] = [*still_box(npc), *text_rows(rows, sum(map(len, rows)))]
	if not page.choices:
		return [actionbar(*box, picture(npc.key, ARROW, motion=Motion.BOB))]
	return [
		*([f"function {ns}:lobby/npc/talk/choose"] if len(page.choices) > 1 else []),
		*(
			f"execute if score @s {ns}.npc.choice matches {pointed} run {actionbar(*box, *choice_rows(npc, page, lang, pointed))}"
			for pointed in range(len(page.choices))
		),
	]

