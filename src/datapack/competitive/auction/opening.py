""" The opening of an auction: the five objects come out of their shrines, a light runs over them and stops on one, which flies to the stand. """
# Imports
import math
from collections.abc import Callable

from stewbeet import JsonDict, Mem, write_function

from ...utils.camera import Point
from ...utils.easing import ease_in_out, ease_out, overshoot, steps, tween
from ...utils.score import Cue, Part, score_events
from ...utils.timeline import timeline_start, write_timeline
from ..ceremony.displays import floats
from ..objects.definitions import OBJECTS, AuctionObject
from ..signs import on_signs
from ..texts import ATTACHED, LANGS, per_lang
from .definitions import (
	BIDS_TICK,
	FLIGHT_TICKS,
	LAND_TICK,
	LEAVE_TICK,
	LIGHT_TICKS,
	SEAT_TICK,
	SHOW_STEP,
	SHOW_TICK,
	STAND,
	WHEEL_DELAYS,
	WHEEL_TICK,
	showcase,
	shrine_middle,
)
from .displays import LIT, moving, pose, shown, tags
from .shots import CUT_TICK, between, entrance_shot, landing_shot

# Constants
WAITING_SIZE: float = 2
LIGHTED_SIZE: float = 3.2
SOLD_SIZE: float = 1.5
""" Blocks of an object in front of its shrine, under the light, then on the stand. """
OUT_TICKS: int = 12
""" An object takes to come out of its shrine. """

ARC: float = 2.1
""" How high above the straight line the middle of a flight is. """

RAY: float = 0.09
""" Half the width of the ray that joins the shrine of the object to the stand. """
FADE_TICK: int = LAND_TICK + 10
FADE_TICKS: int = 14
""" When the ray gets thinner, until nothing is left of it. """


# Functions
def write_opening() -> None:
	""" Write auction/opening/start, run once #lot is the rank of the object on sale, and what the opening is made of. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/auction/opening"
	here: str = f"execute in {ns}:game"
	write_function(f"{path}/start", f"""
dialog clear {ATTACHED}
title {ATTACHED} actionbar ""
scoreboard players set #camera {ns}.competitive 1
{here} run function #cinemalya:v1/launch_path {{with:{entrance_shot().cinemalya(tags=camera_tags(1))}}}

# The light starts as many steps before the object on sale as it makes
scoreboard players operation #light {ns}.competitive = #lot {ns}.competitive
scoreboard players remove #light {ns}.competitive {len(WHEEL_DELAYS)}
{timeline_start("auction_opening")}
""")
	write_function(f"{path}/seat", f"""
gamemode spectator @s
{here} run tp @s {" ".join(map(str, entrance_shot().pose(SEAT_TICK)))}
""")
	write_function(f"{path}/main", "\n".join((
		*(
			f"execute if score #camera {ns}.competitive matches {camera} as @a[tag=!detached,gamemode=spectator] run spectate @e[type=item_display,tag={ns}.auction.camera_{camera},limit=1] @s"
			for camera in (1, 2)
		),
		f"{here} run function {path}/tick",
	)))

	for rank, thing in enumerate(OBJECTS):
		write_showcase(rank, thing)
		write_departure(rank, thing)
	write_light()
	write_landing()
	write_timeline("auction_opening", path, opening_events(path))


def opening_events(path: str) -> list[tuple[int, str]]:
	ns: str = Mem.ctx.project_id
	prize: str = shown("prize", ",limit=1")

	def of_lot(function: str) -> str:
		""" Commands that run <function>_<rank> for the object on sale. """
		return "\n".join(f"execute if score #lot {ns}.competitive matches {rank} run function {path}/{function}_{rank}" for rank in range(len(OBJECTS)))

	events: list[tuple[int, str]] = [
		(SEAT_TICK, f"execute as {ATTACHED} run function {path}/seat"),
		*(event for rank, thing in enumerate(OBJECTS) for event in come_out(rank, thing, SHOW_TICK + SHOW_STEP * rank, path)),
		*((tick, f"function {path}/light {{pitch:{0.7 + 0.08 * step:.2f}}}") for step, tick in enumerate(LIGHT_TICKS)),
		(CUT_TICK - 5, of_lot("camera")),
		(CUT_TICK, f"scoreboard players set #camera {ns}.competitive 2\nfunction {path}/choose"),
		(LEAVE_TICK, of_lot("leave")),
		*flight(LEAVE_TICK, FLIGHT_TICKS, lambda thing: (showcase(thing), STAND), (LIGHTED_SIZE, SOLD_SIZE)),
		*stretch(),
		(LAND_TICK, f"function {path}/land"),
		*tween(prize, LAND_TICK + 2, 10, ease_out, lambda part: pose(SOLD_SIZE * (1.4 - 0.4 * part))),
		(LAND_TICK + 2, of_lot("title")),
		(LAND_TICK + 13, f"tag {prize} add {ns}.auction.hovering"),
		(FADE_TICK, f"function {path}/fade"),
		(FADE_TICK + FADE_TICKS, f"kill {shown('ray')}"),
		*score_events(ATTACHED, sounds()),
		(BIDS_TICK, f"scoreboard players set #auction_opening_active {ns}.data 0\nfunction {ns}:competitive/auction/bids/open"),
	]
	return sorted(events, key=lambda event: event[0])


def camera_tags(number: int) -> list[str]:
	ns: str = Mem.ctx.project_id
	return [f"{ns}.auction", "global.ignore.kill", f"{ns}.auction.camera_{number}"]


def write_showcase(rank: int, thing: AuctionObject) -> None:
	""" Write opening/show_<rank>, which puts an object in its shrine, too small to be seen, and its name in front. """
	x, y, z = shrine_middle(thing)
	out_x, out_y, out_z = showcase(thing)
	label_x, _, label_z = showcase(thing, before=3.4)
	label: str = f"summon text_display {label_x} {y + 1.35} {label_z} {{{tags('label', f'label_{rank}')},billboard:\"vertical\",{LIT},shadow:true,text:TEXT,{pose(0)}}}"
	write_function(f"{Mem.ctx.project_id}:competitive/auction/opening/show_{rank}", f"""
summon item_display {x} {y} {z} {{{tags("lot", f"lot_{rank}")},billboard:"vertical",teleport_duration:2,{LIT},glow_color_override:{thing.rgb},item:{thing.snbt()},item_display:"gui",{pose(0)}}}
{on_signs(label, **{lang: {"text": thing.name(lang), "bold": True} for lang in LANGS})}
particle trail{{color:{thing.rgb},target:[{out_x}, {out_y}, {out_z}],duration:{OUT_TICKS}}} {x} {y} {z} 0.8 1.5 0.8 0 30 force
""")


def come_out(rank: int, thing: AuctionObject, tick: int, path: str) -> list[tuple[int, str]]:
	""" An object leaves its shrine and grows, then its name does. """
	lot, label = (shown(f"{part}_{rank}", ",limit=1") for part in ("lot", "label"))
	ways: list[tuple[int, str]] = []
	for at, part in steps(tick + 1, OUT_TICKS, ease_out):
		x, y, z = between(shrine_middle(thing), showcase(thing), part)
		ways.append((at, f"tp {lot} {x:.3f} {y:.3f} {z:.3f}"))
	return [
		(tick, f"function {path}/show_{rank}"), *ways,
		*tween(lot, tick + 1, OUT_TICKS, overshoot, lambda part: pose(WAITING_SIZE * part)),
		*tween(label, tick + 7, 8, overshoot, lambda part: pose(1.25 * part)),
	]


def write_light() -> None:
	""" Write auction/opening/light, which moves the light to the next object, and auction/opening/choose, which leaves the last one alone. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/auction/opening"
	write_function(f"{path}/light", f"""
scoreboard players add #light {ns}.competitive 1
scoreboard players operation #lit {ns}.competitive = #light {ns}.competitive
scoreboard players operation #lit {ns}.competitive %= #{len(OBJECTS)} {ns}.data
execute as {shown("lot")} run data merge entity @s {{Glowing:0b,start_interpolation:0,interpolation_duration:2,{pose(WAITING_SIZE)}}}
{chr(10).join(
	f"execute if score #lit {ns}.competitive matches {rank} run data merge entity {shown(f'lot_{rank}', ',limit=1')} {{Glowing:1b,start_interpolation:0,interpolation_duration:2,{pose(LIGHTED_SIZE)}}}"
	for rank in range(len(OBJECTS))
)}
$execute as {ATTACHED} at @s run playsound minecraft:block.note_block.hat ambient @s ~ ~ ~ 1 $(pitch)
$execute as {ATTACHED} at @s run playsound minecraft:block.note_block.pling ambient @s ~ ~ ~ 0.5 $(pitch)
""")
	write_function(f"{path}/choose", "\n".join((
		*(f"execute if score #lit {ns}.competitive matches {rank} run tag {shown(f'lot_{rank}')} add {ns}.auction.prize" for rank in range(len(OBJECTS))),
		f"execute as {shown('lot', f',tag=!{ns}.auction.prize')} at @s run particle poof ~ ~ ~ 0.2 0.3 0.2 0.02 8 force",
		f"kill {shown('lot', f',tag=!{ns}.auction.prize')}",
		f"kill {shown('label')}",
	)))


def write_departure(rank: int, thing: AuctionObject) -> None:
	""" Write how an object leaves its shrine for the stand, tied to it by a ray of its color, and what every player reads of it. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:competitive/auction/opening"
	write_function(f"{path}/camera_{rank}", f"function #cinemalya:v1/launch_path {{with:{landing_shot(thing).cinemalya(tags=camera_tags(2))}}}")

	x, y, z = shrine_middle(thing)
	across, up, along = (there - here for here, there in zip((x, y, z), STAND, strict=True))
	yaw: float = math.degrees(math.atan2(-across, along))
	pitch: float = -math.degrees(math.atan2(up, math.hypot(across, along)))
	still: str = f"left_rotation:{floats(0, 0, 0, 1)},right_rotation:{floats(0, 0, 0, 1)}"
	write_function(f"{path}/leave_{rank}", f"""
summon block_display {x} {y} {z} {{{tags("ray")},Rotation:[{yaw:.2f}f,{pitch:.2f}f],{LIT},block_state:"minecraft:{thing.glass}",transformation:{{translation:{floats(-RAY, -RAY, 0)},scale:{floats(2 * RAY, 2 * RAY, 0)},{still}}}}}
particle trail{{color:{thing.rgb},target:{list(STAND)},duration:{FLIGHT_TICKS}}} {x} {y} {z} 0.5 1 0.5 0 60 force
""")
	titles: dict[str, JsonDict] = {lang: {"text": thing.name(lang), "color": thing.color, "bold": True} for lang in LANGS}
	write_function(f"{path}/title_{rank}", f"execute as {ATTACHED} run function {path}/say_{rank}")
	write_function(f"{path}/say_{rank}", f"""
title @s times 3 {BIDS_TICK - LAND_TICK - 14} 8
{per_lang("title @s subtitle TEXT", fr=thing.effect_fr, en=thing.effect_en)}
{per_lang("title @s title TEXT", **titles)}
""")


def flight(tick: int, ticks: int, way: Callable[[AuctionObject], tuple[Point, Point]], sizes: tuple[float, float]) -> list[tuple[int, str]]:
	""" Takes the object on sale from a place to another over an arc, each object having its own way. """
	ns: str = Mem.ctx.project_id
	prize: str = shown("prize", ",limit=1")
	first, last = sizes
	events: list[tuple[int, str]] = tween(prize, tick, ticks, ease_in_out, lambda part: pose(first + (last - first) * part))
	for at, part in steps(tick, ticks, ease_in_out):
		moves: list[str] = []
		for rank, thing in enumerate(OBJECTS):
			x, y, z = between(*way(thing), part)
			moves.append(f"execute if score #lot {ns}.competitive matches {rank} run tp {prize} {x:.3f} {y + ARC * 4 * part * (1 - part):.3f} {z:.3f}")
		events.append((at, "\n".join(moves)))
	return events


def stretch() -> list[tuple[int, str]]:
	""" The ray grows behind the object that flies. """
	ns: str = Mem.ctx.project_id
	lengths: list[float] = [math.dist(shrine_middle(thing), STAND) for thing in OBJECTS]
	return [
		(at, "\n".join(
			f"execute if score #lot {ns}.competitive matches {rank} run data merge entity {shown('ray', ',limit=1')} "
			f"{{start_interpolation:0,interpolation_duration:2,transformation:{{scale:{floats(2 * RAY, 2 * RAY, part * length)}}}}}"
			for rank, length in enumerate(lengths)
		))
		for at, part in steps(LEAVE_TICK + 1, FLIGHT_TICKS, ease_in_out)
	]


def write_landing() -> None:
	""" Write the shock of the object on the stand, and the end of the ray. """
	path: str = f"{Mem.ctx.project_id}:competitive/auction/opening"
	middle: str = f"{STAND[0]} {STAND[1] - 0.9} {STAND[2]}"
	write_function(f"{path}/land", f"""
data merge entity {shown("prize", ",limit=1")} {moving(2, pose(SOLD_SIZE * 1.4))}
particle dust_pillar{{block_state:"gold_block"}} {middle} 1.1 0.1 1.1 0.3 60 force
particle firework {middle} 0.2 0.2 0.2 0.25 40 force
particle flash{{color:-1}} {" ".join(map(str, STAND))} 0 0 0 0 1 force
""")
	ray: str = shown("ray", ",limit=1")
	write_function(f"{path}/fade", "\n".join((
		f"data merge entity {ray} {{start_interpolation:0,interpolation_duration:{FADE_TICKS}}}",
		*(f"data modify entity {ray} transformation.{part}[{axis}] set value 0f" for part in ("scale", "translation") for axis in (0, 1)),
	)))


def sounds() -> list[Cue]:
	""" The bell of a village while the camera flies in, a vault that gives each object, then the shock as one of them lands. """
	return [
		*(Cue(tick=SEAT_TICK + 9 * stroke, sound="block.bell.use", volume=0.9) for stroke in (0, 1)),
		Cue(tick=SEAT_TICK + 11, sound="block.bell.resonate", volume=0.4),
		*(Cue(tick=SHOW_TICK + SHOW_STEP * rank, sound="block.vault.eject_item", volume=0.8, pitch=round(0.8 + 0.1 * rank, 1)) for rank in range(len(OBJECTS))),
		*Part(instrument="bell", volume=0.7, start=WHEEL_TICK + sum(WHEEL_DELAYS[:-1]) + 1, step=3, notes="E6+G#6+B6 . B6+E7").cues(),
		Cue(tick=LEAVE_TICK, sound="item.trident.riptide_1", volume=0.5, pitch=1.2),
		Cue(tick=LAND_TICK, sound="block.heavy_core.place", volume=1, pitch=0.6),
		Cue(tick=LAND_TICK, sound="block.bell.use", volume=0.8, pitch=0.8),
		Cue(tick=LAND_TICK, sound="item.mace.smash_ground", volume=0.6, pitch=0.8),
		*Part(instrument="trumpet", volume=0.25, start=LAND_TICK + 1, step=6, notes="E4+G#4+B4 . . E4+G#4+B4+E5").cues(),
	]

