
# Imports
from stewbeet import Mem, write_function

from ...kits import Kit, KitItem
from .._common.main import pvp_arena_kit
from ..emit import write_modes_calls, write_time_xp_bar


def write_mode():
	ns: str = Mem.ctx.project_id
	mode: str = "castagne"
	path: str = f"{ns}:modes/{mode}"

	# Write /calls/ functions
	write_modes_calls(mode, targets={"joined": f"{ns}:utils/classic_death"})

	# /calls/entity_hurt_player (non-standard call)
	write_function(f"{path}/calls/entity_hurt_player", f"""
advancement revoke @s only {ns}:castagne/entity_hurt_player
execute if data storage {ns}:main {{current_game:"{mode}"}} run function {path}/entity_hurt_player
""")


	# /entity_hurt_player
	write_function(f"{path}/entity_hurt_player", f"""
data modify storage {ns}:temp input set value {{my_id:0,attacker_id:0}}
execute on attacker store result storage {ns}:temp input.attacker_id int 1 run scoreboard players get @s {ns}.id
execute store result storage {ns}:temp input.my_id int 1 run scoreboard players get @s {ns}.id
function {path}/hurt_macro with storage {ns}:temp input
""")

	# /give_items (the shared pvp arena loadout, plus castagne's own fishing rod)
	Kit("castagne",
		items=(*pvp_arena_kit().items, KitItem(item="fishing_rod", slot="hotbar.5")),
		post=f"""
scoreboard players add #initial_count {ns}.data 1
data modify storage {ns}:temp temp set value {{id:0,hurt:[]}}
execute store result storage {ns}:temp temp.id int 1 run scoreboard players get @s {ns}.id
data modify storage {ns}:temp castagne append from storage {ns}:temp temp
data remove storage {ns}:temp temp
""",
	).write(f"{path}/give_items")

	# /hurt_macro
	write_function(f"{path}/hurt_macro", f"""
$execute unless data storage {ns}:temp castagne[{{id:$(attacker_id)}}].hurt[{{id:$(my_id)}}] run data modify storage {ns}:temp castagne[{{id:$(attacker_id)}}].hurt append value {{id:$(my_id)}}
$execute store result score #count {ns}.data run data get storage {ns}:temp castagne[{{id:$(attacker_id)}}].hurt
execute unless score #test_mode {ns}.data matches 1 if score #count {ns}.data >= #initial_count {ns}.data on attacker run advancement grant @s only {ns}:visible/29
""")

	# /process_end
	write_function(f"{path}/process_end", f"""
function {ns}:modes/_common/process_end/winner_by_health

execute if score #process_end {ns}.data matches 200 run function {ns}:engine/restart
""")

	# /second
	write_function(f"{path}/second", f"""
# Classic timer
scoreboard players add #castagne_seconds {ns}.data 1
scoreboard players remove #remaining_time {ns}.data 1
function {path}/xp_bar
execute if score #castagne_seconds {ns}.data matches 15 run gamerule minecraft:fall_damage true

# Actionbar
function {ns}:modes/_common/compute_mins_secs
function {ns}:translations/common/actionbar_time_pvp19

function {ns}:border/second
""")

	# /start
	write_function(f"{path}/start", f"""
execute as @a[tag=!detached] run gamemode survival @s
function {ns}:modes/_common/pvp_arena/start_common
function {ns}:maps/choose_map_for {{id:"castagne", maps:["nuketown_no_barrier","sky_island_tower","floating_island","paralya_lobby","jn_nature_box","adraik_big_ball"]}}
function {ns}:border/start {{after:120,last:10}}

gamerule minecraft:natural_health_regeneration false
gamerule minecraft:fall_damage false

function {ns}:translations/common/pvp19_start

scoreboard players set #remaining_time {ns}.data 903
scoreboard players set #castagne_seconds {ns}.data -3
scoreboard players set #castagne_ticks {ns}.data 0
scoreboard players set #process_end {ns}.data 0
scoreboard objectives setdisplay list {ns}.health

scoreboard objectives add {ns}.temp.kill playerKillCount
scoreboard objectives add {ns}.temp.cooldown_kill dummy

data modify storage {ns}:temp castagne set value []
scoreboard players set #initial_count {ns}.data -1
execute as @a[tag=!detached] run function {path}/give_items
execute if score #squads {ns}.competitive matches 1 run function {ns}:competitive/squads/gather
""")

	# /stop
	write_function(f"{path}/stop", f"""
scoreboard objectives remove {ns}.temp.kill
scoreboard objectives remove {ns}.temp.cooldown_kill
data remove storage {ns}:temp castagne
""")

	# /tick
	write_function(f"{path}/tick", f"""
scoreboard players add #castagne_ticks {ns}.data 1

function {ns}:modes/_common/pvp_arena/combat_tick

# Advancement: two kills within 10 seconds
execute unless score #test_mode {ns}.data matches 1 run advancement grant @a[tag=!detached,scores={{{ns}.temp.kill=1..,{ns}.temp.cooldown_kill=1..}}] only {ns}:visible/9
scoreboard players set @a[tag=!detached,scores={{{ns}.temp.kill=1..}}] {ns}.temp.cooldown_kill 200
scoreboard players remove @a[tag=!detached,scores={{{ns}.temp.kill=1..}}] {ns}.temp.kill 1
scoreboard players remove @a[tag=!detached,scores={{{ns}.temp.cooldown_kill=1..}}] {ns}.temp.cooldown_kill 1

## End game
function {ns}:modes/_common/count_survivors
execute if score #castagne_seconds {ns}.data matches 1.. if score #remaining_players {ns}.data matches ..1 run function {path}/process_end
execute if score #remaining_time {ns}.data matches ..0 run function {path}/process_end
""")

	# /xp_bar
	write_time_xp_bar(f"{path}/xp_bar", 900, "#castagne_seconds")

