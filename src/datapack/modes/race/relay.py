""" The race in relay, when a competitive session plays it in groups: a new driver at every checkpoint, in the same vehicle. """
# Imports
from stewbeet import Mem, write_advancement, write_function

# Constants
SHARED_SCORES: tuple[str, ...] = (
	"checkpoint", "lap", "temp.checkpoint", "temp.pos_on_last_lap", "temp.pv_classement", "temp.id", "respawn_cp_id", "hard_respawn_cp_id",
)
""" What the driver gives their teammates at every checkpoint, so that any of them can drive on from there. """

FASTEST: int = 5000
""" Thousandths of a block per tick. A boat that moves more than that was teleported. """

ROLL_TICKS: int = 20
""" How long a kart rolls on straight ahead after a relay, when its new driver presses no key. """


# Functions
def write_relay() -> None:
	write_turns()
	write_kart_roll()
	write_boat_speed()


def write_turns() -> None:
	""" Write turn/begin, turn/give, run as the driver at a checkpoint or as an absent one, and turn/take_over, for one who left the server. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:modes/race/turn"
	turns: str = f"{ns}:competitive/squads/turns"
	ours: str = f"@a[tag=!detached,predicate={ns}:competitive/same_group]"
	welcome: str = f'function {turns}/welcome {{fr:"À vous de conduire !",en:"Your turn to drive!"}}'
	write_function(f"{path}/begin", f"scoreboard players reset @a[tag={ns}.watcher] {ns}.alive\nexecute as @a[tag={ns}.watcher] run function {turns}/reach_player")

	write_function(f"{path}/give", f"""
scoreboard players operation #group {ns}.competitive = @s {ns}.competitive.group
{chr(10).join(f"scoreboard players operation {ours} {ns}.{score} = @s {ns}.{score}" for score in SHARED_SCORES)}
execute unless function {turns}/pass run return 0

execute on vehicle run tag @s add {ns}.given
execute if score #map_type {ns}.data matches 0 if predicate shopping_kart:input/forward as @e[tag={ns}.given] run function {path}/roll_on
ride @s dismount
clear @s
scoreboard players reset @s {ns}.alive
scoreboard players operation @a[tag={ns}.next_turn] {ns}.temp.sidebar = @s {ns}.temp.sidebar
scoreboard players reset @s {ns}.temp.sidebar
execute if score #map_type {ns}.data matches 1 as @e[tag={ns}.given] run function {path}/keep_speed
execute at @s as @a[tag={ns}.next_turn] run function {path}/take
execute as @e[tag={ns}.given] run tag @s remove {ns}.given
function {turns}/watch
""")

	write_function(f"{path}/tick", f"""
execute if score #race_seconds {ns}.data matches 1.. if score #detect_end {ns}.data matches 0 as @a[tag=!detached,tag=!{ns}.watcher,scores={{{ns}.alive=1}}] if function {turns}/is_absent run function {path}/give
""")

	# /turn/take (at the former driver, whose view the next one keeps)
	write_function(f"{path}/take", f"""
scoreboard players set @s {ns}.alive 1
gamemode adventure @s
execute positioned as @n[tag={ns}.given] run tp @s ~ ~ ~ ~ ~
ride @s mount @e[tag={ns}.given,limit=1]
function {ns}:modes/race/advancements/inventory_changed_confirm
{welcome}
""")

	# The vehicle leaves the server with its driver
	write_function(f"{path}/take_over", f"""
scoreboard players set @s {ns}.alive 1
gamemode adventure @s
execute if score #map_type {ns}.data matches 0 at @s run function {ns}:modes/race/summon_kart
execute if score #map_type {ns}.data matches 0 run tag @e[tag=shopping_kart.kart] add {ns}.vehicle
execute if score #map_type {ns}.data matches 1 at @s run function {ns}:modes/race/summon_boat
execute at @s run ride @s mount @n[tag={ns}.vehicle,predicate=!{ns}:has_player_passenger,distance=..100]
function {ns}:modes/race/checkpoints/respawn/hard
function {ns}:modes/race/advancements/inventory_changed_confirm
{welcome}
""")


def write_kart_roll() -> None:
	""" Write turn/roll_on, run as a kart whose driver changes, and turn/roll, which ends it.

	A kart without a key pressed stops within half a second, about what its new driver needs to react.
	It needs no_steering too: forced_acceleration alone turns it toward the item display it carries.
	"""
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:modes/race/turn"
	roll: str = f"{ns}.competitive.roll"
	write_function(f"{path}/roll_on", f"""
scoreboard players set @s {roll} {ROLL_TICKS}
tag @s add shopping_kart.forced_acceleration
tag @s add shopping_kart.no_steering
""")
	write_function(f"{path}/tick", f"""
execute if score #map_type {ns}.data matches 0 as @e[tag=shopping_kart.forced_acceleration] run function {path}/roll
""")
	write_function(f"{path}/roll", f"""
scoreboard players remove @s {roll} 1
execute on passengers if predicate shopping_kart:input/any on vehicle run scoreboard players set @s {roll} 0
execute if score @s {roll} matches 1.. run return 0
tag @s remove shopping_kart.forced_acceleration
tag @s remove shopping_kart.no_steering
""")


def write_boat_speed() -> None:
	""" Write turn/measure, the speed of a boat at each tick, turn/keep_speed, which gives it to the next driver, and turn/hold_speed.

	A boat moves on the client of its driver, and the server only knows where it is: without this, the next one starts from a standstill.
	The server clears the speed of a driven boat at each of its ticks, then sends what changed.
	So the driver, who ticks right after their boat, writes the same speed again until the next turn.
	"""
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:modes/race/turn"
	place, speed, given = (f"{ns}.competitive.boat_{name}" for name in ("place", "speed", "given"))
	axes: tuple[tuple[str, int], ...] = (("x", 0), ("z", 2))
	write_function(f"{path}/tick", f"execute if score #map_type {ns}.data matches 1 as @e[tag={ns}.vehicle] run function {path}/measure")
	write_function(f"{path}/measure", "\n".join(line for axis, index in axes for line in (
		f"execute store result score #place {ns}.competitive run data get entity @s Pos[{index}] 1000",
		f"scoreboard players operation #moved {ns}.competitive = #place {ns}.competitive",
		f"scoreboard players operation #moved {ns}.competitive -= @s {place}_{axis}",
		f"scoreboard players operation @s {place}_{axis} = #place {ns}.competitive",
		f"execute unless score #moved {ns}.competitive matches -{FASTEST}..{FASTEST} run scoreboard players set #moved {ns}.competitive 0",
		f"scoreboard players operation #moved {ns}.competitive -= @s {speed}_{axis}",
		f"scoreboard players operation #moved {ns}.competitive /= #4 {ns}.data",
		f"scoreboard players operation @s {speed}_{axis} += #moved {ns}.competitive",
	)))
	write_function(f"{path}/keep_speed", "\n".join(
		f"scoreboard players operation @a[tag={ns}.next_turn] {given}_{axis} = @s {speed}_{axis}" for axis, _ in axes
	))

	write_advancement(f"{ns}:race/hold_speed", {
		"criteria": {"requirement": {
			"trigger": "minecraft:tick",
			"conditions": {"player": {"type": "minecraft:entity_scores", "entity": "this", "scores": {f"{given}_x": {"min": -FASTEST}}}},
		}},
		"rewards": {"function": f"{path}/hold_speed"},
	})
	write_function(f"{path}/hold_speed", f"""
advancement revoke @s only {ns}:race/hold_speed
execute unless predicate {ns}:has_vehicle run return run scoreboard players reset @s {given}_x
""" + "\n".join(line for axis, index in axes for line in (
		f"scoreboard players operation #given {ns}.competitive = @s {given}_{axis}",
		f"execute on vehicle store result entity @s Motion[{index}] double 0.001 run scoreboard players get #given {ns}.competitive",
	)))

