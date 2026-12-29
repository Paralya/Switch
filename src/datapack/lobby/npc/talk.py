""" The dialogues of the lobby: a box above the hotbar that only its player sees, in their language, drawn again every tick.

A right click on the character opens it, shows the whole text at once, then turns the page. The mouse wheel goes from one choice to the other.
Scores of a player in {ns}.npc.*: `page` (from 1, over all the characters), `tick` since it opened, `length` until its text is over, `phase` of the box in its loop.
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
	CLOSE_TICKS,
	CLOSING,
	FACE,
	LOOP_TICKS,
	MARKERS,
	OPEN_TICKS,
	OPENING,
	ROWS,
	STILL,
	TAB,
	TURN,
	TURN_TICKS,
)
from ...competitive.texts import LANGS
from .box import Row, actionbar, choice_rows, dumps, on_tick, picture, still_box, stored, talking_face, text_rows, wrap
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

VOICE_PITCHES: tuple[float, ...] = (1.5, 1.68, 1.78, 2.0)
SCORES: tuple[str, ...] = ("page", "tick", "length", "phase", "choice", "slot", "hold")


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

	# The lights, the stars and the blinks of the box, by the tick of its loop
	loop: list[JsonDict] = [
		{
			"box": BOX.text(phase),
			"arrow": ARROW.text(round(1 + math.sin(math.tau * 12 * phase / LOOP_TICKS))),
			"face": FACE.text(BLINK if phase in (40, 41, 42, 118, 119, 120) else STILL),
			"markers": [strip.text(round(1 + math.sin(math.tau * 10 * phase / LOOP_TICKS))) for strip in MARKERS],
		}
		for phase in range(LOOP_TICKS)
	]
	objectives: str = "\n".join(f"scoreboard objectives add {ns}.npc.{score} dummy" for score in SCORES)
	write_function(f"{ns}:load", f"""
# Dialogues of the lobby
{objectives}
data modify storage {ns}:npc loop set value {dumps(loop)}
""")

	# /talk/advance, faster for a moment when the page turns
	write_function(f"{path}/talk/advance", f"""
scoreboard players add @s {ns}.npc.tick 1
scoreboard players add @s {ns}.npc.phase 1
execute if score @s {ns}.npc.tick matches 1..14 run scoreboard players add @s {ns}.npc.phase 2
execute if score @s {ns}.npc.phase matches {LOOP_TICKS}.. run scoreboard players remove @s {ns}.npc.phase {LOOP_TICKS}
execute if score @s {ns}.npc.hold matches 1.. run scoreboard players remove @s {ns}.npc.hold 1
execute store result storage {ns}:npc phase int 1 run scoreboard players get @s {ns}.npc.phase
function {path}/talk/read_loop with storage {ns}:npc
""")
	write_function(f"{path}/talk/read_loop", f"$data modify storage {ns}:npc now set from storage {ns}:npc loop[$(phase)]")

	# /talk/turn
	write_function(f"{path}/talk/turn", f"""
scoreboard players set @s {ns}.npc.tick -1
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
scoreboard players set @s {ns}.npc.phase -1

playsound entity.villager.ambient ambient @s ~ ~ ~
playsound entity.breeze.slide ambient @s ~ ~ ~ 0.35 1.5
""")

	write_function(f"{path}/close", f"""
scoreboard players set @s {ns}.npc.page {closing}
scoreboard players set @s {ns}.npc.tick -1
playsound entity.enderman.teleport ambient @s ~ ~ ~ 0.3 1.2
""")
	leaving: str = "\n".join(on_tick(tick, actionbar(picture(npc.key, CLOSING, tick))) for tick in range(CLOSE_TICKS))
	write_function(f"{path}/closing", f"""
{leaving}
execute if score @s {ns}.npc.hold matches 0 run return run function {ns}:lobby/npc/talk/stop
title @s actionbar ""
""")

	coming: str = "\n".join(
		on_tick(tick - OPEN_TICKS - SPEAK_TICKS, actionbar(picture(npc.key, OPENING, tick))) for tick in range(OPEN_TICKS)
	)
	write_function(f"{path}/opening", f"""
{coming}
{actionbar(*still_box(npc))}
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
			*([f"execute if score @s {ns}.npc.tick matches ..-1 run return run function {ns}:lobby/npc/{npc.key}/opening"] if page is npc.pages[0] else []),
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
			note: str = f"playsound block.note_block.didgeridoo ambient @s ~ ~ ~ 0.4 {voice.choice(VOICE_PITCHES)}"
			lines.append(f"execute if score @s {Mem.ctx.project_id}.npc.tick matches {tick} run {note}")

		lines.append(on_tick(tick, actionbar(
			stored("box", "box"),
			*([picture("box", TURN, tick)] if tick < TURN_TICKS and page is not npc.pages[0] else []),
			picture(npc.key, TAB, 0),
			picture(npc.key, FACE, talking_face(tick)) if talking else stored(npc.key, "face"),
			*text_rows(rows, shown),
		)))
	return lines


def written(npc: Npc, page: Page, rows: list[Row], lang: int) -> list[str]:
	""" The page once its whole text is there, with what the player can do. """
	ns: str = Mem.ctx.project_id
	box: list[JsonDict] = [*still_box(npc), *text_rows(rows, sum(map(len, rows)))]
	if not page.choices:
		return [actionbar(*box, stored("box", "arrow"))]
	return [
		*([f"function {ns}:lobby/npc/talk/choose"] if len(page.choices) > 1 else []),
		*(
			f"execute if score @s {ns}.npc.choice matches {pointed} run {actionbar(*box, *choice_rows(page, lang, pointed))}"
			for pointed in range(len(page.choices))
		),
	]

