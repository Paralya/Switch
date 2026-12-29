
# Imports
from stewbeet import Mem, write_function

from ..emit import write_modes_calls, write_time_xp_bar
from .translations import write_translations


def write_mode():
	ns: str = Mem.ctx.project_id
	mode: str = "warden_escape"
	path: str = f"{ns}:modes/{mode}"
	translations: str = f"{path}/translations"

	# Write /calls/ and /translations/ functions
	write_modes_calls(mode)
	write_translations()

	# /calls/laser_beam (non-standard call)
	write_function(f"{path}/calls/laser_beam", f"""
advancement revoke @s only {ns}:warden_escape/laser_beam
execute unless score #test_mode {ns}.data matches 1 if score #engine_state {ns}.data matches 3 if data storage {ns}:main {{current_game:"{mode}"}} run advancement grant @s only {ns}:visible/70
""")


	# /death
	write_function(f"{path}/death", f"""
function {translations}/death
scoreboard players set @s {ns}.alive 0
function {ns}:utils/classic_death
""")

	# /give_items
	write_function(f"{path}/give_items", f"""
loot give @s loot {ns}:i/stardust_sword
""")

	# /joined
	write_function(f"{path}/joined", f"""
gamemode spectator @s
function {path}/death
""")

	# /player_tick
	write_function(f"{path}/player_tick", f"""
data modify storage {ns}:main sus set value {{anger:150}}
data modify storage {ns}:main sus.uuid set from entity @s UUID
execute as @e[type=warden,distance=..3,sort=nearest] run function {path}/warden_sus
""")

	# /process_end
	write_function(f"{path}/process_end", f"""
scoreboard players add #process_end {ns}.data 1
function {ns}:modes/_common/process_end/grace

execute if score #process_end {ns}.data matches 1 as @a[tag=!detached,scores={{{ns}.alive=1..}}] at @s run function {ns}:engine/add_win
function {ns}:translations/common/process_end_survivors
execute if score #process_end {ns}.data = #end_at {ns}.data as @a[tag=!detached] run gamemode spectator @s
execute if score #process_end {ns}.data = #end_at {ns}.data as @a[tag=!detached,sort=random] run function {path}/death
execute if score #process_end {ns}.data = #end_at {ns}.data as @a[tag=!detached] run function {ns}:player/trigger/rating/print_current_game

execute if score #process_end {ns}.data matches 200 run function {ns}:engine/restart
""")

	# /second
	write_function(f"{path}/second", f"""
scoreboard players add #warden_escape_seconds {ns}.data 1
execute if score #remaining_time {ns}.data matches 1.. run scoreboard players remove #remaining_time {ns}.data 1

execute if score #warden_escape_seconds {ns}.data matches 0.. run function {path}/xp_bar
execute if score #warden_escape_seconds {ns}.data matches 0 run function {path}/spawn_wardens
execute if score #warden_escape_seconds {ns}.data matches 10 run function {path}/spawn_wardens
execute if score #warden_escape_seconds {ns}.data matches 20 run function {path}/spawn_wardens
execute if score #warden_escape_seconds {ns}.data matches 30 run function {path}/spawn_wardens
execute if score #warden_escape_seconds {ns}.data matches ..-1 run tp @e[type=warden] 0 -10000 0
execute if score #warden_escape_seconds {ns}.data matches ..-1 run kill @e[type=warden]

# Suicidaire advancement
execute as @a[tag=!detached] run function {path}/suicidaire_advancement
""")

	# /spawn_wardens
	write_function(f"{path}/spawn_wardens", f"""
# Depending on the map, spawn two wardens for each spawn
execute if data storage {ns}:main {{map:"warden_forest"}} as @e[limit=2] run summon warden 4079 108 2079
execute if data storage {ns}:main {{map:"warden_forest"}} as @e[limit=2] run summon warden 4119 108 2119
execute if data storage {ns}:main {{map:"warden_forest"}} as @e[limit=2] run summon warden 4039 108 2119
execute if data storage {ns}:main {{map:"warden_forest"}} as @e[limit=2] run summon warden 4119 108 2039
execute if data storage {ns}:main {{map:"warden_forest"}} as @e[limit=2] run summon warden 4039 108 2039
execute if data storage {ns}:main {{map:"cathedrale_liege"}} as @e[limit=2] run summon warden -1961 122 -5944
execute if data storage {ns}:main {{map:"cathedrale_liege"}} as @e[limit=2] run summon warden -1897 122 -5944
execute if data storage {ns}:main {{map:"cathedrale_liege"}} as @e[limit=2] run summon warden -1879 120 -5944
execute if data storage {ns}:main {{map:"cathedrale_liege"}} as @e[limit=2] run summon warden -1896 120 -5963
execute if data storage {ns}:main {{map:"cathedrale_liege"}} as @e[limit=2] run summon warden -1897 120 -5932
execute if data storage {ns}:main {{map:"cathedrale_liege"}} as @e[limit=2] run summon warden -1979 121 -5944
execute if data storage {ns}:main {{map:"new_grounds"}} as @e[limit=2] run summon warden -5953 113 47
execute if data storage {ns}:main {{map:"new_grounds"}} as @e[limit=2] run summon warden -5953 113 81
execute if data storage {ns}:main {{map:"new_grounds"}} as @e[limit=2] run summon warden -5919 113 47
execute if data storage {ns}:main {{map:"new_grounds"}} as @e[limit=2] run summon warden -5987 113 47
execute if data storage {ns}:main {{map:"new_grounds"}} as @e[limit=2] run summon warden -5953 113 13
execute if data storage {ns}:main {{map:"warden_escape_statue"}} as @e[limit=2] run summon warden 56.0 137 8050.0
execute if data storage {ns}:main {{map:"warden_escape_statue"}} as @e[limit=2] run summon warden 78 127 8027
execute if data storage {ns}:main {{map:"warden_escape_statue"}} as @e[limit=2] run summon warden 78 126 8072
execute if data storage {ns}:main {{map:"warden_escape_statue"}} as @e[limit=2] run summon warden 33 126 8072
execute if data storage {ns}:main {{map:"warden_escape_statue"}} as @e[limit=2] run summon warden 33 126 8027

# One new warden out of four also brings a small spider, rolled per warden
execute at @e[type=warden,tag=!{ns}.glowed] if predicate {ns}:chance/0.25 run summon spider ~ ~ ~ {{attributes:[{{id:"minecraft:scale",base:0.35}},{{id:"minecraft:max_health",base:2}}],Health:2f}}

# Make the new wardens glow 2 seconds
effect give @e[type=warden,tag=!{ns}.glowed] glowing 2 255 true
tag @e[type=warden,tag=!{ns}.glowed] add {ns}.glowed

# Make them join the team
team join {ns}.temp.mobs @e[type=warden]
team join {ns}.temp.mobs @e[type=spider]
""")

	# /start (translation ref rewritten)
	write_function(f"{path}/start", f"""
function {ns}:modes/_common/no_pvp_start

## Téléportation des joueurs
scoreboard players set #dont_regenerate {ns}.data 1
scoreboard players set #do_spreadplayers {ns}.data 1
function {ns}:maps/choose_map_for {{id:"warden_escape", maps:["warden_forest","cathedrale_liege","new_grounds","warden_escape_statue"]}}
execute if data storage {ns}:main {{map:"cathedrale_liege"}} run tp @a[tag=!detached] -1925 120 -5944
execute if data storage {ns}:main {{map:"new_grounds"}} run tp @a[tag=!detached] -5953 113 47
execute if data storage {ns}:main {{map:"warden_escape_statue"}} run tp @a[tag=!detached] 56.0 136 8050.0

gamerule minecraft:show_death_messages false
gamerule minecraft:natural_health_regeneration false
gamerule minecraft:keep_inventory true

team add {ns}.temp.mobs
scoreboard players set #remaining_time {ns}.data 91
scoreboard players set #warden_escape_seconds {ns}.data -6
scoreboard players set #warden_escape_ticks {ns}.data 0
scoreboard players set #process_end {ns}.data 0
scoreboard objectives add {ns}.temp.snowballs_shot minecraft.used:minecraft.snowball
execute as @a[tag=!detached] at @s run function {ns}:modes/warden_escape/give_items
""")

	# /stop
	write_function(f"{path}/stop", f"""
scoreboard objectives remove {ns}.temp.snowballs_shot
team remove {ns}.temp.mobs
""")

	# /suicidaire_advancement
	write_function(f"{path}/suicidaire_advancement", f"""
scoreboard players set #count {ns}.data 0
tag @s add {ns}.temp
execute as @e[type=warden] on target if entity @s[tag={ns}.temp] run scoreboard players add #count {ns}.data 1
tag @s remove {ns}.temp
execute unless score #test_mode {ns}.data matches 1 if score #count {ns}.data matches 8.. run advancement grant @s only {ns}:visible/26
""")

	# /tick
	write_function(f"{path}/tick", f"""
scoreboard players add #warden_escape_ticks {ns}.data 1

# Manage death and items
function {ns}:utils/on_death_run_function {{function:"{path}/death"}}
kill @e[type=item,distance=0..]

# Player tick to change Warden Sus
execute as @a[tag=!detached,gamemode=adventure] at @s run function {path}/player_tick

# Infinite snowball, in a slot a sword coming back from the offhand leaves first
execute as @a[tag=!detached] if items entity @s hotbar.1 *[custom_data~{{{ns}:{{stardust_sword:true}}}}] run item replace entity @s hotbar.0 from entity @s hotbar.1
item replace entity @a[tag=!detached] hotbar.1 with snowball 16
execute unless score #test_mode {ns}.data matches 1 run advancement grant @a[tag=!detached,scores={{{ns}.temp.snowballs_shot=42..}}] only {ns}:visible/72

# Process end
execute if score #warden_escape_seconds {ns}.data matches 1.. unless entity @a[scores={{{ns}.alive=1..}}] run function {path}/process_end
execute if score #remaining_time {ns}.data matches 0 run function {path}/process_end
""")

	# /warden_sus
	write_function(f"{path}/warden_sus", f"""
scoreboard players set #success {ns}.data 0
data modify storage {ns}:main suspects set from entity @s anger.suspects
execute unless data storage {ns}:main suspects[0] run scoreboard players set #success {ns}.data 1
execute if score #success {ns}.data matches 0 if data storage {ns}:main suspects[0] run function {path}/warden_sus_loop
execute if score #success {ns}.data matches 1 if data storage {ns}:main suspects[0] run data modify entity @s anger.suspects prepend from storage {ns}:main sus
execute if score #success {ns}.data matches 1 unless data storage {ns}:main suspects[0] run data modify entity @s anger.suspects append from storage {ns}:main sus
""")

	# /warden_sus_loop
	write_function(f"{path}/warden_sus_loop", f"""
execute store success score #success {ns}.data run data modify storage {ns}:main suspects[0].uuid set from storage {ns}:main sus.uuid
data remove storage {ns}:main suspects[0]
execute if score #success {ns}.data matches 1 if data storage {ns}:main suspects[0] run function {path}/warden_sus_loop
""")

	# /xp_bar
	write_time_xp_bar(f"{path}/xp_bar", 90, "#warden_escape_seconds")

