""" The ceremony of a prestige: at the end of a game, everyone online is taken above the lobby to watch it.

The server and the screen effects of `src/resource_pack/prestige/` each count the ticks of `definitions.py`, so a lagging server slows both down.
"""
# Imports
from stewbeet import Mem, write_function

from ...resource_pack.prestige.effects import OPENING_EFFECT, PULL_EFFECT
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
from .shots import SHOTS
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
	blocks: str = ",".join(f'"{level.block}"' for level in LEVELS)
	write_function(f"{ns}:prestige/load", f"""
data modify storage {ns}:prestige accents set value [0,{accents}]
data modify storage {ns}:prestige blocks set value ["",{blocks}]
""")

	# /start (with a pending player online, while no game nor vote runs)
	write_function(f"{path}/start", f"""
execute in minecraft:overworld run forceload add {SHOT_CHUNKS}
{stage} run function {ns}:prestige/stage/prepare
tag @a remove {ns}.prestige.hero
tag @r[tag={ns}.prestige.pending] add {ns}.prestige.hero
scoreboard players set #ceremony_applied {ns}.data 0

scoreboard players operation #level {ns}.data = @a[tag={ns}.prestige.hero,limit=1] {ns}.prestige
scoreboard players add #level {ns}.data 1
scoreboard players operation #level_bonus {ns}.data = #level {ns}.data
scoreboard players operation #level_bonus {ns}.data *= #{BONUS_PERCENT} {ns}.data
execute store result storage {ns}:prestige ceremony.rank int 1 run scoreboard players get #level {ns}.data
function {path}/colors with storage {ns}:prestige ceremony

tag @a[scores={{{ns}.lang=0..}},team=!{ns}.tutorial] add {ns}.prestige.viewer
posteffect add @a[tag={ns}.prestige.viewer] {ns}:{PULL_EFFECT}
stopsound @a[tag={ns}.prestige.viewer]
execute as @a[tag={ns}.prestige.viewer] at @s run playsound entity.warden.sonic_charge ambient @s ~ ~ ~ 1 1.2
{timeline_start("ceremony")}
""")
	write_function(f"{path}/colors", f"""
$data modify storage {ns}:prestige ceremony.accent set from storage {ns}:prestige accents[$(rank)]
$data modify storage {ns}:prestige ceremony.block set from storage {ns}:prestige blocks[$(rank)]
$data modify storage {ns}:prestige ceremony.badge set from storage {ns}:prestige badges[$(rank)]
""")

	# /main (every tick of a ceremony)
	write_function(f"{path}/main", f"""
# A hero who leaves before the impact has lost nothing, and gets their ceremony at the end of another game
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
	events: list[tuple[int, str]] = [
		(SEAT_TICK, f"""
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
{stage} run function {ns}:prestige/stage/take_off
"""),
		(ORBIT_TICK + 12, f"function {path}/subtitle/nothing"),
		(CONVERGE_TICK, f"{stage} run function {ns}:prestige/stage/converge"),
		(IMPLODE_TICK, f"{top} run function {ns}:prestige/stage/implode"),
		(IMPACT_TICK, f"""
execute as @a[tag={ns}.prestige.hero] run function {ns}:prestige/apply
scoreboard players set #ceremony_applied {ns}.data 1
{top} run function {ns}:prestige/stage/impact with storage {ns}:prestige ceremony
"""),
		(IMPACT_TICK + 1, f"{top} run function {ns}:prestige/stage/unfold"),
		(IMPACT_TICK + 19, f"{top} run function {ns}:prestige/stage/settle"),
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
	for number, shot in enumerate(SHOTS, start=1):
		tag: str = f"{ns}.prestige.shot_{number}"
		events += [
			(shot.launch_tick, f'{stage} run function #cinemalya:v1/launch_path {{with:{shot.cinemalya(tags=[f"{ns}.prestige.stage", tag])}}}'),
			(shot.start, f"""
tag @e[type=item_display,tag={ns}.prestige.camera] remove {ns}.prestige.camera
tag @e[type=item_display,tag={tag}] add {ns}.prestige.camera
"""),
		]
	return sorted(events, key=lambda event: event[0])

