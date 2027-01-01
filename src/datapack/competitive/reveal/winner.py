""" The end of the reveal: the light that runs over the games of a tie, then the row of the winner turns to gold, covers the board and opens on its name. """
# Imports
import itertools
from collections.abc import Callable

from stewbeet import Mem, write_function

from ...utils.easing import ease_in_out, ease_out, overshoot, tween
from ...utils.timeline import timeline_start, write_timeline
from ..board import scaled
from ..ceremony.displays import floats
from ..definitions import BOARD_X, BOARD_Y, BOARD_Z, PALACE_Z
from ..signs import on_signs
from ..texts import ATTACHED, as_macro, per_lang
from ..vote import SLOTS
from .definitions import (
	CENTER,
	CENTER_TICK,
	CLOSE_TICK,
	DRAW_DELAYS,
	FRONT,
	FULL,
	GILD_TICK,
	LAYOUTS,
	MIDDLE,
	OPEN_TICK,
	SEAT_TICKS,
	SPREAD_TICK,
	WIDTH,
	WINNER_TICKS,
)
from .rows import LIT, STILL
from .shots import pull_back

# Constants
NAME_SCALES: tuple[tuple[str, float], ...] = (("..8", 10), ("9..13", 7), ("14..18", 5), ("19..", 4))
""" Of the name of the winner, for its number of letters: each fills the board. """
TITLE_SCALE: float = 2.6
""" Of the words over it. """

FRAME: float = 0.35
""" Width of the gold left around the board once it opens. """
SPREAD_TICKS: int = OPEN_TICK - SPREAD_TICK

FIREWORKS: tuple[tuple[int, float, int], ...] = ((0, -6, 0xFFD24A), (0, 7, 0x5AC8FF), (16, -8, 0x8CF03C), (20, 9, 0xFF9A3C), (36, -5, 0xFF4D9E), (38, 6, 0xFFD24A))
""" (ticks after the board opens, x, color) of the rockets that leave from behind the podium. """

FANFARE: tuple[tuple[int, tuple[int, ...]], ...] = ((0, (0, 4, 7, 12)), (8, (7,)), (12, (7,)), (16, (5, 9, 12, 17)), (24, (7, 11, 14, 19)), (32, (12, 16, 19, 24)))
""" (ticks after the board opens, semitones above F#3) of its chords. """


# Functions
def write_winner() -> None:
	write_draw()
	write_start()
	write_rows_end()
	write_name()


def write_draw() -> None:
	""" Write reveal/draw, which slows down over the games of a tie and stops on the one the engine drew. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/reveal/draw"
	competitive: str = f"{ns}.competitive"
	slots: range = range(1, SLOTS + 1)
	tie: dict[str, object] = {"fr": {"text": "Égalité, le hasard choisit...", "color": "#FFD24A", "bold": True}, "en": {"text": "A tie, luck decides...", "color": "#FFD24A", "bold": True}}
	write_function(f"{path}/start", f"""
{chr(10).join(f"execute if score #winner {competitive} matches {slot} run scoreboard players operation #light {competitive} = #row_{slot} {competitive}" for slot in slots)}
scoreboard players remove #light {competitive} {len(DRAW_DELAYS)}
execute as {ATTACHED} run function {path}/say
{timeline_start("reveal_draw")}
""")
	write_function(f"{path}/say", per_lang("title @s actionbar TEXT", **tie))

	# The tied games are the first rows. A light that steps back by the number of steps ends on the winner
	ticks: list[int] = [0, *itertools.accumulate(DRAW_DELAYS)]
	events: list[tuple[int, str]] = [(tick, f"function {path}/light {{pitch:{0.8 + 0.08 * step:.2f}}}") for step, tick in enumerate(ticks[:-1])]
	events.append((ticks[-1], f"scoreboard players set #reveal_draw_active {ns}.data 0\nfunction {ns}:competitive/reveal/winner/start"))
	write_timeline("reveal_draw", path, events)
	write_function(f"{path}/light", f"""
scoreboard players add #light {competitive} 1
scoreboard players operation #lit {competitive} = #light {competitive}
scoreboard players operation #lit {competitive} %= #tied {competitive}
execute as @e[tag={ns}.reveal.back] run data merge entity @s {{block_state:"gray_concrete",brightness:{{sky:7,block:7}}}}
{chr(10).join(f'execute if score #row_{slot} {competitive} = #lit {competitive} run data merge entity @e[tag={ns}.reveal.back_{slot},limit=1] {{block_state:"yellow_concrete",brightness:{{sky:15,block:15}}}}' for slot in slots)}
$execute as {ATTACHED} at @s run playsound minecraft:block.note_block.hat ambient @s ~ ~ ~ 1 $(pitch)
$execute as {ATTACHED} at @s run playsound minecraft:block.note_block.pling ambient @s ~ ~ ~ 0.6 $(pitch)
""")


def write_start() -> None:
	""" Write reveal/winner/start and its timeline. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/reveal/winner"
	competitive: str = f"{ns}.competitive"
	temp: str = f"storage {ns}:competitive temp"
	watched: str = f"entity @e[type=item_display,tag={ns}.reveal.camera_1,limit=1]"
	write_function(f"{path}/start", f"""
execute store result {temp}.winner.slot int 1 run scoreboard players get #winner {competitive}
scoreboard players operation #index {competitive} = #winner {competitive}
execute store result {temp}.winner.index int 1 run scoreboard players remove #index {competitive} 1
data modify {temp}.view.pos set from {watched} Pos
data modify {temp}.view.rot set from {watched} Rotation
execute in {ns}:game run function {path}/pull_back with {temp}.view
{timeline_start("reveal_winner")}
""")
	write_function(f"{path}/pull_back", (
		f'$function #cinemalya:v1/launch_path {{with:{{{pull_back()},tags:["{competitive}.board","{ns}.reveal.camera_2"]}}}}'
	))

	gold, board, name, words = (f"@e[tag={ns}.reveal.{part},limit=1]" for part in ("gold", "board", "winner", "next"))
	width, height = BOARD_X[1] - BOARD_X[0], BOARD_Y[1] - BOARD_Y[0]

	def grow(letters: str, scale: float) -> list[tuple[int, str]]:
		""" The name appears, when it has this many letters. """
		poses: list[tuple[int, str]] = tween(name, OPEN_TICK + 1, 14, overshoot, lambda part: words_pose(scale * part))
		return [(tick, f"execute if score #letters {competitive} matches {letters} run {command}") for tick, command in poses]
	rockets: list[tuple[int, str]] = [(OPEN_TICK + tick, rocket(x, color)) for tick, x, color in FIREWORKS]
	chords: list[tuple[int, str]] = [(OPEN_TICK + tick, chord(notes)) for tick, notes in FANFARE]
	write_timeline("reveal_winner", path, sorted((
		(SEAT_TICKS, f"scoreboard players set #camera {competitive} 2"),
		(GILD_TICK, f"function {path}/gild with {temp}.winner"),
		*((CLOSE_TICK + 2 * row, f"function {path}/close {{row:{row}}}") for row in range(SLOTS)),
		(CENTER_TICK, f"function {path}/center with {temp}.winner"),
		(SPREAD_TICK, f"function {path}/spread with {temp}.winner"),
		*tween(gold, SPREAD_TICK + 1, SPREAD_TICKS, ease_in_out, plate(
			lambda part: (WIDTH + (width - WIDTH) * part, LAYOUTS[0].bar + (height - LAYOUTS[0].bar) * part), 0.24,
		)),
		(OPEN_TICK, f"function {path}/open with {temp}.winner"),
		*tween(board, OPEN_TICK + 1, 12, ease_out, plate(lambda part: (width - 2 * FRAME, (height - 2 * FRAME) * part), 0.26)),
		*(event for letters, scale in NAME_SCALES for event in grow(letters, scale)),
		*tween(words, OPEN_TICK + 8, 12, overshoot, lambda part: words_pose(TITLE_SCALE * part)),
		*rockets, *chords,
		(WINNER_TICKS, f"scoreboard players set #reveal_winner_active {ns}.data 0\nscoreboard players set #reveal {competitive} 2\nfunction {ns}:engine/launch_game/transition"),
	), key=lambda event: event[0]))


def plate(size: Callable[[float], tuple[float, float]], depth: float) -> Callable[[float], str]:
	""" Poses of a block display that stays centered on its entity, from its width and height for the part of the way done. """
	def pose(part: float) -> str:
		width, height = size(part)
		return f"transformation:{{translation:{floats(-width / 2, -height / 2, 0)},{STILL},scale:{floats(width, height, depth)}}}"
	return pose


def words_pose(scale: float) -> str:
	""" A text whose middle stays on its entity. """
	return f"transformation:{{translation:{floats(0, -0.13 * scale, 0)},{STILL},scale:{floats(scale, scale, 1)}}}"


def write_rows_end() -> None:
	""" Write what happens to the rows: the bar of the winner fills with gold, the others close from the top down, then the winner goes to the middle. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/reveal/winner"
	competitive: str = f"{ns}.competitive"
	write_function(f"{path}/gild", f"""
$scoreboard players set #to_bar_$(slot) {competitive} {FULL}
$data modify entity @e[tag={ns}.reveal.bar_$(slot),limit=1] block_state set value "minecraft:gold_block"
execute as {ATTACHED} at @s run playsound minecraft:block.beacon.power_select ambient @s ~ ~ ~ 0.7 1.4
execute as {ATTACHED} at @s run playsound minecraft:block.trial_spawner.about_to_spawn_item ambient @s ~ ~ ~ 1 1.1
""")
	write_function(f"{path}/close", "\n".join(
		f"$execute if score #row_{slot} {competitive} matches $(row) unless score #winner {competitive} matches {slot} run function {path}/close_row {{slot:{slot}}}" for slot in range(1, SLOTS + 1)
	))
	write_function(f"{path}/close_row", f"""
$scoreboard players set #to_open_$(slot) {competitive} 0
$scoreboard players add #to_place_$(slot) {competitive} {FULL // 2}
execute as {ATTACHED} at @s run playsound minecraft:block.iron_trapdoor.close ambient @s ~ ~ ~ 0.4 1.2
""")
	write_function(f"{path}/center", "\n".join(
		f"$execute if score #layout {competitive} matches {index} run scoreboard players set #to_place_$(slot) {competitive} {round((layout.first - MIDDLE) / layout.height * FULL)}"
		for index, layout in enumerate(LAYOUTS)
	))


def write_name() -> None:
	""" Write reveal/winner/spread, where the gold takes over from the row of the winner, and reveal/winner/open, which shows its name. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/reveal/winner"
	competitive: str = f"{ns}.competitive"

	def summoned(entity: str, part: str, place: str, nbt: str) -> str:
		return f'execute in {ns}:game run summon {entity} {place} {{Tags:["{competitive}.board","global.ignore.kill","{ns}.reveal.{part}"],{LIT},{nbt}}}'

	flat: Callable[[float], str] = plate(lambda _: (WIDTH, LAYOUTS[0].bar), 0.24)
	write_function(f"{path}/spread", f"""
{summoned("block_display", "gold", f"{CENTER} {MIDDLE} {BOARD_Z - 0.02}", f'block_state:"gold_block",{flat(0)}')}
$scoreboard players set #to_open_$(slot) {competitive} 0
execute as {ATTACHED} at @s run playsound minecraft:block.trial_spawner.open_shutter ambient @s ~ ~ ~ 1 0.8
""")

	text: str = f"background:0,shadow:true,line_width:2000,transformation:{scaled(0)}"
	closed: Callable[[float], str] = plate(lambda _: (BOARD_X[1] - BOARD_X[0] - 2 * FRAME, 0), 0.26)
	name: str = on_signs(summoned(
		"text_display", "winner", f"{CENTER} {MIDDLE - 0.5} {FRONT + 0.05}",
		f'{text},text:["",{{nbt:"selections[$(index)].display_name_LANG",storage:"{ns}:main",interpret:true,bold:true}}]',
	))
	write_function(f"{path}/open", f"""
kill @e[tag={ns}.reveal.row]
kill @e[tag={ns}.reveal.title]
{summoned("block_display", "board", f"{CENTER} {MIDDLE} {BOARD_Z - 0.02}", f'block_state:"black_concrete",{closed(0)}')}
{on_signs(
	summoned("text_display", "next", f"{CENTER} {MIDDLE + 2} {FRONT + 0.05}", f"{text},text:TEXT"),
	fr={"text": "PROCHAIN JEU", "color": "#C9CDD6", "bold": True}, en={"text": "NEXT GAME", "color": "#C9CDD6", "bold": True},
)}
{as_macro(name)}
{as_macro(on_signs(f"execute store result score #letters {competitive} run data get storage {ns}:main selections[$(index)].display_name_LANG.text"))}
execute in {ns}:game run particle flash{{color:-11190}} {CENTER} {MIDDLE} {FRONT + 1} 3 1.5 0 0 4 force
execute in {ns}:game run particle totem_of_undying {CENTER} {MIDDLE} {FRONT + 0.5} 5 1.5 0.3 0.5 160 force
$execute as {ATTACHED} run function {path}/say {{index:$(index)}}
execute as {ATTACHED} at @s run playsound minecraft:ui.toast.challenge_complete ambient @s ~ ~ ~ 0.8 1
execute as {ATTACHED} at @s run playsound {ns}:explosion ambient @s ~ ~ ~ 0.4 1.4
""")
	write_function(f"{path}/say", "\n".join(
		f'$execute if score @s {ns}.lang matches {score} run title @s actionbar ["",{{text:"{before}",color:"#FFD24A"}},{{nbt:"selections[$(index)].display_name_{lang}",storage:"{ns}:main",interpret:true,bold:true}}]'
		for score, (lang, before) in enumerate((("fr", "Prochain jeu : "), ("en", "Next game: ")))
	))


def rocket(x: float, color: int) -> str:
	ns: str = Mem.ctx.project_id
	explosion: str = f'{{shape:"large_ball",colors:[I;{color}],fade_colors:[I;16777215],has_trail:true,has_twinkle:true}}'
	return (
		f'execute in {ns}:game run summon firework_rocket {CENTER + x} 106 {PALACE_Z - 33} {{Tags:["global.ignore.kill"],Life:0,LifeTime:17,'
		f'FireworksItem:{{id:"minecraft:firework_rocket",components:{{"minecraft:fireworks":{{flight_duration:1,explosions:[{explosion}]}}}}}}}}'
	)


def chord(notes: tuple[int, ...]) -> str:
	return "\n".join(
		f"execute as {ATTACHED} at @s run playsound minecraft:block.note_block.{instrument} ambient @s ~ ~ ~ 0.8 {2 ** ((note - 12) / 12):.3f}"
		for note in notes for instrument in ("bell", "harp")
	)

