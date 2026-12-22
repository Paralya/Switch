""" The end of the reveal: the light that runs over the games of a tie, then the name of the winner alone on the board. """
# Imports
import itertools

from stewbeet import Mem, write_function

from ...utils.timeline import timeline_start, write_timeline
from ..board import scaled
from ..definitions import BOARD_X, BOARD_Y, BOARD_Z
from ..texts import ATTACHED, LANGS, per_lang
from ..vote import SLOTS
from .definitions import CENTER, CUT_TICK, DRAW_DELAYS, FRONT, MIDDLE, WINNER_TICKS
from .rows import LIT, STILL
from .shots import final_shot

# Constants
NAME_SCALE: float = 5
FRAME: float = 0.35
""" Width of the gold frame that closes around the winner. """

FIREWORKS: tuple[tuple[int, float, int], ...] = ((0, -6, 0xFFD24A), (0, 7, 0x5AC8FF), (16, -8, 0x8CF03C), (20, 9, 0xFF9A3C), (36, -5, 0xFF4D9E), (38, 6, 0xFFD24A))
""" (ticks after the cut, x, color) of the rockets that leave from behind the podium. """

FANFARE: tuple[tuple[int, tuple[int, ...]], ...] = ((0, (0, 4, 7, 12)), (8, (7,)), (12, (7,)), (16, (5, 9, 12, 17)), (24, (7, 11, 14, 19)), (32, (12, 16, 19, 24)))
""" (ticks after the cut, semitones above F#3) of its chords. """


# Functions
def write_winner() -> None:
	write_draw()
	write_fall()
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


def write_fall() -> None:
	""" Write reveal/winner/start, its timeline, and the fall of the games that lose. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/reveal/winner"
	competitive: str = f"{ns}.competitive"
	write_function(f"{path}/start", f"""
execute store result storage {ns}:competitive temp.winner.slot int 1 run scoreboard players get #winner {competitive}
scoreboard players operation #index {competitive} = #winner {competitive}
execute store result storage {ns}:competitive temp.winner.index int 1 run scoreboard players remove #index {competitive} 1
execute in {ns}:competitive run function #cinemalya:v1/launch_path {{with:{final_shot().cinemalya(tags=[f"{competitive}.board", f"{ns}.reveal.camera_2"])}}}
{timeline_start("reveal_winner")}
""")

	rockets: list[tuple[int, str]] = [(CUT_TICK + tick, rocket(x, color)) for tick, x, color in FIREWORKS]
	chords: list[tuple[int, str]] = [(CUT_TICK + tick, chord(notes)) for tick, notes in FANFARE]
	events: list[tuple[int, str]] = [
		(0, f"function {path}/fall with storage {ns}:competitive temp.winner"),
		(CUT_TICK, f"function {path}/cut with storage {ns}:competitive temp.winner"),
		(CUT_TICK + 1, f"function {path}/swell"),
		(CUT_TICK + 6, f"function {path}/rest"),
		*rockets, *chords,
		(WINNER_TICKS, f"scoreboard players set #reveal_winner_active {ns}.data 0\nscoreboard players set #reveal {competitive} 2\nfunction {ns}:engine/launch_game/transition"),
	]
	write_timeline("reveal_winner", path, sorted(events, key=lambda event: event[0]))

	write_function(f"{path}/fall", f"""
$tag @e[tag={ns}.reveal.row_$(slot)] add {ns}.reveal.kept
execute as @e[tag={ns}.reveal.row,tag=!{ns}.reveal.kept] run data merge entity @s {{teleport_duration:{CUT_TICK - 2},start_interpolation:0,interpolation_duration:{CUT_TICK - 2},transformation:{{left_rotation:[0f,0f,-0.12f,0.993f]}}}}
execute as @e[tag={ns}.reveal.row,tag=!{ns}.reveal.kept] at @s run tp @s ~ ~-12 ~
$data merge entity @e[tag={ns}.reveal.back_$(slot),limit=1] {{block_state:"gold_block",brightness:{{sky:15,block:15}}}}
$data merge entity @e[tag={ns}.reveal.bar_$(slot),limit=1] {{block_state:"gold_block"}}
execute as {ATTACHED} at @s run playsound minecraft:block.beacon.deactivate ambient @s ~ ~ ~ 1 1.4
execute as {ATTACHED} at @s run playsound minecraft:block.trial_spawner.about_to_spawn_item ambient @s ~ ~ ~ 1 1.2
""")


def rocket(x: float, color: int) -> str:
	ns: str = Mem.ctx.project_id
	explosion: str = f'{{shape:"large_ball",colors:[I;{color}],fade_colors:[I;16777215],has_trail:true,has_twinkle:true}}'
	return (
		f'execute in {ns}:competitive run summon firework_rocket {CENTER + x} 106 -33 {{Tags:["global.ignore.kill"],Life:0,LifeTime:17,'
		f'FireworksItem:{{id:"minecraft:firework_rocket",components:{{"minecraft:fireworks":{{flight_duration:1,explosions:[{explosion}]}}}}}}}}'
	)


def chord(notes: tuple[int, ...]) -> str:
	return "\n".join(
		f"execute as {ATTACHED} at @s run playsound minecraft:block.note_block.{instrument} ambient @s ~ ~ ~ 0.8 {2 ** ((note - 12) / 12):.3f}"
		for note in notes for instrument in ("bell", "harp")
	)


def write_name() -> None:
	""" Write reveal/winner/cut, which shows the winner alone in a gold frame from another camera. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/reveal/winner"
	competitive: str = f"{ns}.competitive"
	tags: str = f'"{competitive}.board","global.ignore.kill"'
	text: str = f"background:0,shadow:true,line_width:2000,{LIT}"
	names: dict[str, str] = {lang: f'{{nbt:"selections[$(index)].display_name_{lang}",storage:"{ns}:main",interpret:true,bold:true}}' for lang in LANGS}

	# The four sides of the frame leave its corners, each a (corner, length) of a turn
	width, height = BOARD_X[1] - BOARD_X[0], BOARD_Y[1] - BOARD_Y[0]
	sides: tuple[tuple[float, float, str, str], ...] = (
		(BOARD_X[0], BOARD_Y[0], f"[0f,{FRAME}f,0.3f]", f"[{width}f,{FRAME}f,0.3f]"),
		(BOARD_X[0], BOARD_Y[1] - FRAME, f"[0f,{FRAME}f,0.3f]", f"[{width}f,{FRAME}f,0.3f]"),
		(BOARD_X[0], BOARD_Y[0], f"[{FRAME}f,0f,0.3f]", f"[{FRAME}f,{height}f,0.3f]"),
		(BOARD_X[1] - FRAME, BOARD_Y[0], f"[{FRAME}f,0f,0.3f]", f"[{FRAME}f,{height}f,0.3f]"),
	)
	frame: str = "\n".join(
		f'execute in {ns}:competitive run summon block_display {x} {y} {BOARD_Z - 0.02} {{Tags:[{tags},"{ns}.reveal.side_{side}"],block_state:"gold_block",{LIT},transformation:{{translation:[0f,0f,0f],{STILL},scale:{start}}}}}'
		for side, (x, y, start, _) in enumerate(sides)
	)
	write_function(f"{path}/cut", f"""
scoreboard players set #camera {competitive} 2
kill @e[tag={ns}.reveal.row]
{frame}
execute in {ns}:competitive run summon text_display {CENTER} {MIDDLE + 1.7} {FRONT} {{Tags:[{tags}],{text},transformation:{scaled(2.6)},text:{{text:"PROCHAIN JEU",color:"#C9CDD6",bold:true}}}}
$execute in {ns}:competitive run summon text_display {CENTER} {MIDDLE - 1.1} {FRONT} {{Tags:[{tags},"{ns}.reveal.winner"],{text},transformation:{scaled(0.3)},text:["",{names["fr"]}]}}
execute in {ns}:competitive run particle flash{{color:-11190}} {CENTER} {MIDDLE} {FRONT + 1} 3 1.5 0 0 4 force
execute in {ns}:competitive run particle totem_of_undying {CENTER} {MIDDLE} {FRONT + 0.5} 5 1.5 0.3 0.5 160 force
$execute as {ATTACHED} run function {path}/say {{index:$(index)}}
execute as {ATTACHED} at @s run playsound minecraft:ui.toast.challenge_complete ambient @s ~ ~ ~ 0.8 1
execute as {ATTACHED} at @s run playsound minecraft:entity.generic.explode ambient @s ~ ~ ~ 0.4 1.4
""")
	big: float = NAME_SCALE * 1.18
	write_function(f"{path}/swell", "\n".join((
		f"data merge entity @e[tag={ns}.reveal.winner,limit=1] {{start_interpolation:0,interpolation_duration:5,transformation:{{scale:[{big:.2f}f,{big:.2f}f,1f]}}}}",
		*(f"data merge entity @e[tag={ns}.reveal.side_{side},limit=1] {{start_interpolation:0,interpolation_duration:9,transformation:{{scale:{end}}}}}" for side, (_, _, _, end) in enumerate(sides)),
	)))
	write_function(f"{path}/rest", f"data merge entity @e[tag={ns}.reveal.winner,limit=1] {{start_interpolation:0,interpolation_duration:4,transformation:{{scale:[{NAME_SCALE}f,{NAME_SCALE}f,1f]}}}}")
	write_function(f"{path}/say", "\n".join(
		f'$execute if score @s {ns}.lang matches {score} run title @s actionbar ["",{{text:"{before}",color:"#FFD24A"}},{names[lang]}]'
		for score, (lang, before) in enumerate((("fr", "Prochain jeu : "), ("en", "Next game: ")))
	))

