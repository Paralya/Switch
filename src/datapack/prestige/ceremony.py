""" The ceremony of a prestige: at the end of a game, everyone online is taken above the lobby to watch it.

The server and the screen effects of `src/resource_pack/prestige/` each count the ticks of `definitions.py`, so a lagging server slows both down.
"""
# Imports
from stewbeet import Mem, write_function

from ...resource_pack.prestige.effects import MIXED_EFFECT, OPENING_EFFECT, PULL_EFFECT, STAGE_EFFECT
from ..utils.camera import Shot
from ..utils.timeline import timeline_start, write_timeline
from .definitions import (
	BEAM_STEP,
	BEAM_TICK,
	BEAT_TICKS,
	BONUS_PERCENT,
	CONVERGE_TICK,
	END_TICK,
	IMPACT_TICK,
	IMPLODE_TICK,
	LEVELS,
	LIFT_HEIGHT,
	ORBIT_TICK,
	RETURN_TICK,
	SEAT_TICK,
	SPAWN,
	TITLE_TICK,
)
from .formation import GROUPS, MAX_HEROES, Formation
from .shots import shots
from .soundtrack import beam_sound, soundtrack_events
from .stage import write_stage
from .subtitles import write_subtitles
from .viewers import write_viewers

# Constants
SHOT_CHUNKS: str = "-16 -64 15 -1"
""" Where the cameras fly, next to the chunk of the spawn, which is always loaded. """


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
data modify storage {ns}:prestige formations set value [{{}},{",".join(Formation(heroes).nbt() for heroes in GROUPS)}]
""")

	# /start (with a pending player online, while no game nor vote runs)
	places: str = "\n".join(
		f"data modify storage {ns}:prestige ceremony.heroes[{index}] merge from storage {ns}:prestige formation.places[{index}]" for index in range(MAX_HEROES)
	)
	write_function(f"{path}/start", f"""
execute in minecraft:overworld run forceload add {SHOT_CHUNKS}
tag @a remove {ns}.prestige.hero
tag @a[tag={ns}.prestige.pending,sort=random,limit={MAX_HEROES}] add {ns}.prestige.hero
scoreboard players set #ceremony_applied {ns}.data 0

# The highest level gives the ceremony its colour and its light beams
scoreboard players set #heroes {ns}.data 0
scoreboard players set #level {ns}.data 0
scoreboard players set #mixed_levels {ns}.data 0
data modify storage {ns}:prestige ceremony set value {{heroes:[]}}
execute as @a[tag={ns}.prestige.hero] run function {path}/enlist
scoreboard players operation #level_bonus {ns}.data = #level {ns}.data
scoreboard players operation #level_bonus {ns}.data *= #{BONUS_PERCENT} {ns}.data
execute store result storage {ns}:prestige ceremony.rank int 1 run scoreboard players get #level {ns}.data
execute store result score #crowned {ns}.data store result storage {ns}:prestige ceremony.count int 1 run scoreboard players get #heroes {ns}.data
function {path}/set_up with storage {ns}:prestige ceremony
{places}
{stage} run function {ns}:prestige/stage/prepare

tag @a[scores={{{ns}.lang=0..}},team=!{ns}.tutorial] add {ns}.prestige.viewer
tag {mid_jump()} remove {ns}.prestige.viewer
posteffect add @a[tag={ns}.prestige.viewer] {ns}:{PULL_EFFECT}
stopsound @a[tag={ns}.prestige.viewer]
execute as @a[tag={ns}.prestige.viewer] at @s run playsound entity.warden.sonic_charge ambient @s ~ ~ ~ 1 1.2
{timeline_start("ceremony")}
""")
	write_function(f"{path}/set_up", f"""
$data modify storage {ns}:prestige formation set from storage {ns}:prestige formations[$(count)]
$data modify storage {ns}:prestige ceremony.accent set from storage {ns}:prestige accents[$(rank)]
$data modify storage {ns}:prestige ceremony.effect set value "{STAGE_EFFECT}$(rank)"
$execute if score #mixed_levels {ns}.data matches 1 run data modify storage {ns}:prestige ceremony.effect set value "{MIXED_EFFECT}$(rank)"
""")

	# /enlist (as a hero, who takes the next slot)
	write_function(f"{path}/enlist", f"""
execute store result score @s {ns}.prestige.slot run scoreboard players add #heroes {ns}.data 1
scoreboard players operation #rank {ns}.data = @s {ns}.prestige
scoreboard players add #rank {ns}.data 1
execute if score #heroes {ns}.data matches 2.. unless score #rank {ns}.data = #level {ns}.data run scoreboard players set #mixed_levels {ns}.data 1
scoreboard players operation #level {ns}.data > #rank {ns}.data

data modify storage {ns}:prestige hero set value {{}}
execute store result storage {ns}:prestige hero.slot int 1 run scoreboard players get @s {ns}.prestige.slot
execute store result storage {ns}:prestige hero.rank int 1 run scoreboard players get #rank {ns}.data
function {path}/read_badge with storage {ns}:prestige hero
data modify storage {ns}:prestige ceremony.heroes append from storage {ns}:prestige hero
""")
	write_function(f"{path}/read_badge", f"$data modify storage {ns}:prestige hero.badge set from storage {ns}:prestige badges[$(rank)]")

	# /main (every tick of a ceremony)
	write_function(f"{path}/main", f"""
# Heroes who leave before the impact have lost nothing, and get their ceremony at the end of another game
execute if score #ceremony_applied {ns}.data matches 0 unless entity @a[tag={ns}.prestige.hero] run return run function {path}/clean

function {path}/tick
{stage} as @a[tag={ns}.prestige.seated] run spectate @e[type=item_display,tag={ns}.prestige.camera,distance=..100,limit=1] @s
{stage} run function {ns}:prestige/stage/tick
""")
	write_timeline("ceremony", path, timeline_events(path, stage))

	# /clean (at the end, or as soon as a ceremony is cut short; the next tick then starts another one, or the vote)
	write_function(f"{path}/clean", f"""
scoreboard players set #ceremony_active {ns}.data 0
execute as @a[tag={ns}.prestige.viewer] at @s run function {path}/viewer/leave
tag @a remove {ns}.prestige.hero
{stage} run function {ns}:prestige/stage/clear
execute in minecraft:overworld run forceload remove {SHOT_CHUNKS}
""")


def timeline_events(path: str, stage: str) -> list[tuple[int, str]]:
	""" What happens at each tick of the ceremony, in order.

	Args:
		path:  Folder of the ceremony functions.
		stage: The start of an `execute` command that runs from the spawn of the lobby.
	"""
	ns: str = Mem.ctx.project_id
	top: str = f"{stage} positioned ~ ~{LIFT_HEIGHT:g} ~"
	formation: str = f"with storage {ns}:prestige formation"
	forfeits: str = "\n".join(
		f"execute unless entity @a[tag={ns}.prestige.hero,scores={{{ns}.prestige.slot={slot}}}] run function {ns}:prestige/stage/forfeit {{slot:{slot}}}"
		for slot in GROUPS
	)
	events: list[tuple[int, str]] = [
		(SEAT_TICK, f"""
execute as {mid_jump()} run function {path}/viewer/leave
execute as @a[tag={ns}.prestige.viewer] at @s run function {path}/viewer/seat
posteffect add @a[tag={ns}.prestige.seated] {ns}:{OPENING_EFFECT}
{stage} run function {ns}:prestige/stage/build
"""),
		*(
			(BEAM_TICK + BEAM_STEP * index, f"execute if score #level {ns}.data matches {index + 1}.. run {beam_sound(index)}")
			for index in range(len(LEVELS))
		),
		*(
			(TITLE_TICK + delay, f"{top} run function {ns}:prestige/stage/fireworks with storage {ns}:prestige ceremony")
			for delay in (-8, 30, 62)
		),
		*soundtrack_events(),
		(BEAT_TICKS[0] + 4, f"function {path}/subtitle/renounces"),
		(BEAT_TICKS[1], f"{stage} run function {ns}:prestige/stage/relics"),
		(BEAT_TICKS[2] + 4, f"function {path}/subtitle/wealth"),
		(ORBIT_TICK, f"""
function {path}/viewer/title with storage {ns}:prestige ceremony
{stage} run function {ns}:prestige/stage/take_off {formation}
"""),
		(ORBIT_TICK + 12, f"function {path}/subtitle/nothing"),
		(CONVERGE_TICK, f"{stage} run function {ns}:prestige/stage/converge"),
		(IMPLODE_TICK, f"{top} run function {ns}:prestige/stage/implode"),
		(IMPACT_TICK, f"""
execute as @a[tag={ns}.prestige.hero] run function {ns}:prestige/apply
scoreboard players set #ceremony_applied {ns}.data 1
{top} run function {path}/forfeits
{top} run function {ns}:prestige/stage/impact
"""),
		(IMPACT_TICK + 1, f"{top} run function {ns}:prestige/stage/unfold {formation}"),
		(IMPACT_TICK + 19, f"{top} run function {ns}:prestige/stage/settle {formation}"),
		(IMPACT_TICK + 48, f"function {path}/subtitle/reaches"),
		(IMPACT_TICK + 92, f"function {path}/subtitle/bonus"),
		(RETURN_TICK, f"""
execute as @a[tag={ns}.prestige.seated] at @s run function {path}/viewer/return
{stage} run function {ns}:prestige/stage/clear
"""),
		(END_TICK, f"""
function {path}/subtitle/recap
function {path}/clean
"""),
	]
	write_function(f"{path}/forfeits", f"""
{forfeits}
execute store result score #crowned {ns}.data run data get storage {ns}:prestige ceremony.heroes
""")
	for number, versions in enumerate(zip(*(shots(Formation(heroes).half_width) for heroes in GROUPS), strict=True), start=1):
		tag: str = f"{ns}.prestige.shot_{number}"
		launches: str = "\n".join(
			f"execute if score #heroes {ns}.data matches {heroes} {stage.removeprefix('execute ')} "
			f'run function #cinemalya:v1/launch_path {{with:{version.cinemalya(tags=[f"{ns}.prestige.stage", tag])}}}'
			for heroes, version in zip(GROUPS, versions, strict=True)
		)
		shot: Shot = versions[0]
		events += [
			(shot.launch_tick, launches),
			(shot.start, f"""
tag @e[type=item_display,tag={ns}.prestige.camera] remove {ns}.prestige.camera
tag @e[type=item_display,tag={tag}] add {ns}.prestige.camera
"""),
		]
	return sorted(events, key=lambda event: event[0])


def mid_jump() -> str:
	""" Viewers in the air during a timed lobby jump, which the ceremony would ruin. A hero stays, as nothing starts without them. """
	ns: str = Mem.ctx.project_id
	return f"@a[tag={ns}.prestige.viewer,tag={ns}.jump_timing,tag=!{ns}.prestige.hero,nbt={{OnGround:false}}]"

