""" The ceremony of a prestige: at the end of a game, everyone online is taken above the lobby to watch it.

Players who reach the same level together share one. Those of several levels follow each other, the lowest level first.
The server and the screen effects of `src/resource_pack/prestige/` each count the ticks of `definitions.py`, so a lagging server slows both down.
"""
# Imports
from collections.abc import Collection

from stewbeet import Mem, write_function

from ...resource_pack.prestige.effects import PULL_EFFECT
from ..utils.camera import Shot
from ..utils.timeline import timeline_start, write_timeline
from .definitions import (
	BEAM_STEP,
	BEAM_TICK,
	BEAT_TICKS,
	BONUS_PERCENT,
	BONUS_TICK,
	CALL_TICK,
	CODA_RANK,
	CODA_TICKS,
	END_TICK,
	GROUPS,
	IMPACT_TICK,
	IMPLODE_TICK,
	LANDING_TICK,
	LEVELS,
	LIFT_HEIGHT,
	LIGHT_TICKS,
	LOAD_TICKS,
	MAX_HEROES,
	ORBIT_TICK,
	RANKS,
	RETURN_TICK,
	REVEAL_TICK,
	SEAT_TICK,
	SPAWN,
	TITLE_TICK,
	row,
)
from .openings import OPENINGS
from .openings.opening import Event
from .shots import SETTLE, WITHDRAW
from .soundtrack import beam_sound, soundtrack_events
from .stage import write_stage
from .subtitles import write_subtitles
from .viewers import write_viewers

# Constants
SHOT_CHUNKS: str = "-16 -64 15 -1"
""" Where the cameras fly, next to the chunk of the spawn, which the world itself keeps loaded: releasing it at the end would undo that. """

LOBBY_VIEW: str = "0.5 69 0.5 0 0"
""" Position and rotation of the players who come from another dimension, until the ceremony starts. """

GROUP_DISTANCE: float = 0.5
""" Blocks a camera stands farther for each block between the middle of a group and its last hero. """


# Functions
def write_ceremony() -> None:
	""" Write the start, the timeline and the end of the ceremony. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:prestige/ceremony"
	stage: str = f"execute in minecraft:overworld positioned {' '.join(map(str, SPAWN))}"
	write_stage()
	write_viewers()
	write_subtitles()

	accents: str = ",".join(str(int(level.accent[1:], 16)) for level in LEVELS)
	write_function(f"{ns}:prestige/load", f"""
scoreboard objectives add {ns}.prestige.slot dummy
data modify storage {ns}:prestige accents set value [0,{accents}]
""")

	# /start (with a pending player online, while no game nor vote runs)
	pending: str = f"tag={ns}.prestige.pending"
	write_function(f"{path}/start", f"""
execute in minecraft:overworld run forceload add {SHOT_CHUNKS}
{stage} run function {ns}:prestige/stage/prepare
scoreboard players set #ceremony_applied {ns}.data 0

# The lowest level asked for, and everyone who is about to reach it
tag @a remove {ns}.prestige.hero
scoreboard players set #heroes {ns}.data 0
scoreboard players set #level {ns}.data {len(LEVELS)}
scoreboard players operation #level {ns}.data < @a[{pending}] {ns}.prestige
execute as @a[{pending},sort=random] if score @s {ns}.prestige = #level {ns}.data run function {path}/enlist
scoreboard players add #level {ns}.data 1

scoreboard players operation #share {ns}.data = #level {ns}.data
scoreboard players add #share {ns}.data 1
scoreboard players operation #share {ns}.data /= #heroes {ns}.data
scoreboard players remove #share {ns}.data 1
scoreboard players operation #level_bonus {ns}.data = #level {ns}.data
scoreboard players operation #level_bonus {ns}.data *= #{BONUS_PERCENT} {ns}.data
execute store result storage {ns}:prestige ceremony.rank int 1 run scoreboard players get #level {ns}.data
execute store result storage {ns}:prestige ceremony.count int 1 run scoreboard players get #heroes {ns}.data
function {path}/colors with storage {ns}:prestige ceremony

tag @a[scores={{{ns}.lang=0..}},team=!{ns}.tutorial] add {ns}.prestige.viewer
tag {mid_jump()} remove {ns}.prestige.viewer
{timeline_start("ceremony")}
execute as @a[tag={ns}.prestige.viewer] at @s unless dimension minecraft:overworld run scoreboard players set #ceremony_ticks {ns}.data -{LIGHT_TICKS + LOAD_TICKS}
""")
	write_function(f"{path}/enlist", f"""
execute if score #heroes {ns}.data matches {MAX_HEROES}.. run return fail
tag @s add {ns}.prestige.hero
execute store result score @s {ns}.prestige.slot run scoreboard players add #heroes {ns}.data 1
""")
	write_function(f"{path}/colors", f"""
$data modify storage {ns}:prestige ceremony.accent set from storage {ns}:prestige accents[$(rank)]
$data modify storage {ns}:prestige ceremony.badge set from storage {ns}:prestige badges[$(rank)]
""")

	# /main (every tick of a ceremony)
	staged: list[Event] = opening_events(stage)
	every_tick: str = "\n".join(
		f"execute if score #ceremony_ticks {ns}.data matches {when.start}..{when.stop - 1} run {command}"
		for when, command in staged if isinstance(when, range)
	)
	write_function(f"{path}/main", f"""
# Heroes who leave before the impact have lost nothing, and get their ceremony at the end of another game
execute if score #ceremony_applied {ns}.data matches 0 unless entity @a[tag={ns}.prestige.hero] run return run function {path}/clean

function {path}/tick
{stage} as @a[tag={ns}.prestige.seated] run spectate @e[type=item_display,tag={ns}.prestige.camera,distance=..100,limit=1] @s
{stage} run function {ns}:prestige/stage/tick
{every_tick}
""")
	write_timeline("ceremony", path, timeline_events(path, stage, [(when, command) for when, command in staged if isinstance(when, int)]))

	# /clean (at the end, or as soon as a ceremony is cut short; the next tick then starts another one, or the vote)
	write_function(f"{path}/clean", f"""
scoreboard players set #ceremony_active {ns}.data 0
execute as @a[tag={ns}.prestige.viewer] at @s run function {path}/viewer/leave
tag @a remove {ns}.prestige.hero
{stage} run function {ns}:prestige/stage/clear
execute in minecraft:overworld run forceload remove {SHOT_CHUNKS}
""")


def opening_events(stage: str) -> list[Event]:
	""" The cameras and the events of every opening, each command once, for the levels that share it.

	Args:
		stage: The start of an `execute` command that runs from the spawn of the lobby.
	"""
	ranks_by_event: dict[Event, list[int]] = {}
	for rank, opening in OPENINGS.items():
		launches: list[Event] = [launch for number, shot in enumerate(opening.shots, start=1) for launch in camera_launches(number, shot)]
		for event in (*launches, *opening.events()):
			ranks_by_event.setdefault(event, []).append(rank)
	return [(when, " ".join(filter(None, (stage, level_test(ranks), "run", command)))) for (when, command), ranks in ranks_by_event.items()]


def camera_launches(number: int, shot: Shot) -> list[Event]:
	""" Tick and command that launch the camera of a shot, for each number of heroes it has to show. """
	ns: str = Mem.ctx.project_id
	tags: list[str] = [f"{ns}.prestige.stage", f"{ns}.prestige.shot_{number}"]
	return [
		(shot.launch_tick, (
			f"execute if score #heroes {ns}.data matches {heroes} "
			f"run function #cinemalya:v1/launch_path {{with:{shot.farther(GROUP_DISTANCE * row(heroes)[-1]).cinemalya(tags)}}}"
		))
		for heroes in GROUPS
	]


def level_test(ranks: Collection[int]) -> str:
	""" Conditions of an `execute` that only the ceremonies of these levels pass, nothing when they all do. """
	ns: str = Mem.ctx.project_id
	if len(ranks) == 1:
		return f"if score #level {ns}.data matches {next(iter(ranks))}"
	return " ".join(f"unless score #level {ns}.data matches {rank}" for rank in RANKS if rank not in ranks)


def timeline_events(path: str, stage: str, staged: list[tuple[int, str]]) -> list[tuple[int, str]]:
	""" What happens at each tick of the ceremony, in order.

	Args:
		path:   Folder of the ceremony functions.
		stage:  The start of an `execute` command that runs from the spawn of the lobby.
		staged: What the openings of the levels add.
	"""
	ns: str = Mem.ctx.project_id
	top: str = f"{stage} positioned ~ ~{LIFT_HEIGHT:g} ~"
	short, coda = (f"if score #level {ns}.data matches {ranks}" for ranks in (f"..{CODA_RANK - 1}", f"{CODA_RANK}.."))
	move: str = f"execute in minecraft:overworld run tp @a[tag={ns}.prestige.seated]"
	events: list[tuple[int, str]] = [
		(-LOAD_TICKS, f"""
execute as @a[tag={ns}.prestige.viewer] at @s unless dimension minecraft:overworld run function {path}/viewer/seat
{move} {LOBBY_VIEW}
"""),
		(CALL_TICK, f"""
posteffect add @a[tag={ns}.prestige.viewer] {ns}:{PULL_EFFECT}
stopsound @a[tag={ns}.prestige.viewer]
execute as @a[tag={ns}.prestige.viewer] at @s run playsound entity.warden.sonic_charge ambient @s ~ ~ ~ 1 1.2
"""),
		(SEAT_TICK, f"""
execute as {mid_jump()} run function {path}/viewer/leave
posteffect remove @a[tag={ns}.prestige.viewer] {ns}:{PULL_EFFECT}
execute as @a[tag={ns}.prestige.viewer,tag=!{ns}.prestige.seated] at @s run function {path}/viewer/seat
{move} {" ".join(map(str, WITHDRAW.pose(REVEAL_TICK)))}
function {path}/viewer/opening with storage {ns}:prestige ceremony
{stage} run function {ns}:prestige/stage/build
"""),
		*(
			(BEAM_TICK + BEAM_STEP * index, f"execute if score #level {ns}.data matches {index + 1}.. run {beam_sound(index)}")
			for index in range(len(LEVELS))
		),
		*(
			(TITLE_TICK + delay, f"{top} {levels}run function {ns}:prestige/stage/fireworks with storage {ns}:prestige ceremony")
			for delay, levels in ((-8, ""), (30, ""), (62, f"{coda} "))
		),
		*soundtrack_events(),
		(BEAT_TICKS[0] + 4, f"function {path}/subtitle/renounces"),
		(BEAT_TICKS[2] + 4, f"function {path}/subtitle/wealth"),
		(ORBIT_TICK, f"function {path}/viewer/title with storage {ns}:prestige ceremony"),
		(ORBIT_TICK + 12, f"function {path}/subtitle/restarts"),
		(IMPLODE_TICK, f"{top} run function {ns}:prestige/stage/implode"),

		# While the screen is black, as a mannequin slides to the place it is sent to
		(IMPACT_TICK - 4, f"{top} run function {ns}:prestige/stage/line_up"),
		(IMPACT_TICK, f"""
execute as @a[tag={ns}.prestige.hero] run function {ns}:prestige/apply
scoreboard players set #ceremony_applied {ns}.data 1
{top} run function {ns}:prestige/stage/roll_call
{top} run function {ns}:prestige/stage/impact with storage {ns}:prestige ceremony
"""),
		(IMPACT_TICK + 1, f"{top} run function {ns}:prestige/stage/unfold"),
		(IMPACT_TICK + 19, f"{top} run function {ns}:prestige/stage/settle"),

		# An action bar lasts 60 ticks: the last line is said again for it to fade along with the picture
		(IMPACT_TICK + 44, f"execute {coda} run function {path}/subtitle/reaches"),
		*(
			(tick, f"execute {levels} run function {path}/subtitle/{sentence}")
			for first, skipped, levels, sentence in ((LANDING_TICK + 6, CODA_TICKS, short, "reaches_bonus"), (BONUS_TICK, 0, coda, "bonus"))
			for tick in (first, RETURN_TICK - skipped - 60)
		),

		# The `clean` of a level without a coda stops the timeline before the later end
		*(
			event for skipped, levels in ((CODA_TICKS, short), (0, coda)) for event in (
				(RETURN_TICK - skipped, f"""
execute {levels} as @a[tag={ns}.prestige.seated] at @s run function {path}/viewer/return
{stage} {levels} run function {ns}:prestige/stage/clear
"""),
				(END_TICK - skipped, f"""
execute {levels} run function {path}/subtitle/recap
execute {levels} run function {path}/clean
"""),
			)
		),
		*((tick, f"{stage} run {command}") for tick, command in camera_launches(3, SETTLE) if isinstance(tick, int)),
		*staged,
	]

	# Every opening cuts at the same ticks as the first one, and SETTLE follows them all
	for number, shot in enumerate((*OPENINGS[1].shots, SETTLE), start=1):
		events.append((shot.start, f"""
tag @e[type=item_display,tag={ns}.prestige.camera] remove {ns}.prestige.camera
tag @e[type=item_display,tag={ns}.prestige.shot_{number}] add {ns}.prestige.camera
"""))
	return sorted(events, key=lambda event: event[0])


def mid_jump() -> str:
	""" Viewers in the air during a timed lobby jump, which the ceremony would ruin. Heroes stay, as nothing starts without them. """
	ns: str = Mem.ctx.project_id
	return f"@a[tag={ns}.prestige.viewer,tag={ns}.jump_timing,tag=!{ns}.prestige.hero,nbt={{OnGround:false}}]"

