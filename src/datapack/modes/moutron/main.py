
# Imports
from stewbeet import Mem, write_function

from ..emit import write_modes_calls, write_time_xp_bar
from .translations import write_translations


def write_mode():
	ns: str = Mem.ctx.project_id
	mode: str = "moutron"
	path: str = f"{ns}:modes/{mode}"
	translations: str = f"{path}/translations"

	# Write /calls/ and /translations/ functions
	write_modes_calls(mode)
	write_translations()


	# /adv_kill
	write_function(f"{path}/adv_kill", f"""
scoreboard players add @s {ns}.temp.kill 1
execute unless score #test_mode {ns}.data matches 1 if score @s {ns}.temp.kill matches 3 run advancement grant @s only {ns}:visible/27
""")

	# /death
	write_function(f"{path}/death", f"""
function {translations}/death
execute if entity @s[gamemode=!spectator] at @s as @p[tag={ns}.moutron_killer] run function {path}/adv_kill
execute if entity @s[gamemode=!spectator] run scoreboard players add @s {ns}.stats.deaths 1

ride @s dismount
execute unless score #process_end {ns}.data matches 1.. if entity @s[gamemode=spectator] at @n[type=marker,tag={ns}.selected_map] run tp @s ~ ~ ~ ~ ~
gamemode spectator @s
effect clear @s
effect give @s night_vision infinite 255 true
clear @s
""")

	# /joined
	write_function(f"{path}/joined", f"""
gamemode spectator @s
function {path}/death
""")

	# /kill_kart (as the crashed kart, at its position)
	write_function(f"{path}/kill_kart", f"""
# Identify the victim (the rider) so they can't be credited for killing themselves
scoreboard players set #victim_id {ns}.id -1
execute on passengers if entity @s[type=player] run scoreboard players operation #victim_id {ns}.id = @s {ns}.id

# Read the owner of the nearest trail marker the kart crashed into (owner id stored on the marker)
scoreboard players set #player_id {ns}.id -2
execute at @s as @n[type=marker,tag={ns}.moutron_marker,distance=..3] run scoreboard players operation #player_id {ns}.id = @s {ns}.id

# If that trail belongs to another player, tag them as the killer (read by /death)
execute if score #player_id {ns}.id matches 0.. unless score #player_id {ns}.id = #victim_id {ns}.id as @a[tag=!detached,predicate={ns}:has_same_id] run tag @s add {ns}.moutron_killer

# Dismount passengers and kill them
execute on passengers run function {path}/death

# Remove the temporary tag
tag @a[tag={ns}.moutron_killer] remove {ns}.moutron_killer

# Kill the sheep
tp @s 0 -10000 0
kill @s
""")

	# /marker_tick
	write_function(f"{path}/marker_tick", f"""
# Increase score
scoreboard players add @s {ns}.temp.moutron 1

# Place stained glass depending on color
execute if score @s {ns}.temp.moutron matches 3 if score @s {ns}.temp.color matches 1 run fill ~-0.2 ~ ~-0.2 ~0.2 ~ ~0.2 orange_stained_glass replace air
execute if score @s {ns}.temp.moutron matches 3 if score @s {ns}.temp.color matches 2 run fill ~-0.2 ~ ~-0.2 ~0.2 ~ ~0.2 magenta_stained_glass replace air
execute if score @s {ns}.temp.moutron matches 3 if score @s {ns}.temp.color matches 3 run fill ~-0.2 ~ ~-0.2 ~0.2 ~ ~0.2 light_blue_stained_glass replace air
execute if score @s {ns}.temp.moutron matches 3 if score @s {ns}.temp.color matches 4 run fill ~-0.2 ~ ~-0.2 ~0.2 ~ ~0.2 yellow_stained_glass replace air
execute if score @s {ns}.temp.moutron matches 3 if score @s {ns}.temp.color matches 5 run fill ~-0.2 ~ ~-0.2 ~0.2 ~ ~0.2 lime_stained_glass replace air
execute if score @s {ns}.temp.moutron matches 3 if score @s {ns}.temp.color matches 6 run fill ~-0.2 ~ ~-0.2 ~0.2 ~ ~0.2 pink_stained_glass replace air
execute if score @s {ns}.temp.moutron matches 3 if score @s {ns}.temp.color matches 7 run fill ~-0.2 ~ ~-0.2 ~0.2 ~ ~0.2 gray_stained_glass replace air
execute if score @s {ns}.temp.moutron matches 3 if score @s {ns}.temp.color matches 8 run fill ~-0.2 ~ ~-0.2 ~0.2 ~ ~0.2 light_gray_stained_glass replace air
execute if score @s {ns}.temp.moutron matches 3 if score @s {ns}.temp.color matches 9 run fill ~-0.2 ~ ~-0.2 ~0.2 ~ ~0.2 cyan_stained_glass replace air
execute if score @s {ns}.temp.moutron matches 3 if score @s {ns}.temp.color matches 10 run fill ~-0.2 ~ ~-0.2 ~0.2 ~ ~0.2 purple_stained_glass replace air
execute if score @s {ns}.temp.moutron matches 3 if score @s {ns}.temp.color matches 11 run fill ~-0.2 ~ ~-0.2 ~0.2 ~ ~0.2 blue_stained_glass replace air
execute if score @s {ns}.temp.moutron matches 3 if score @s {ns}.temp.color matches 12 run fill ~-0.2 ~ ~-0.2 ~0.2 ~ ~0.2 brown_stained_glass replace air
execute if score @s {ns}.temp.moutron matches 3 if score @s {ns}.temp.color matches 13 run fill ~-0.2 ~ ~-0.2 ~0.2 ~ ~0.2 green_stained_glass replace air
execute if score @s {ns}.temp.moutron matches 3 if score @s {ns}.temp.color matches 14 run fill ~-0.2 ~ ~-0.2 ~0.2 ~ ~0.2 red_stained_glass replace air
execute if score @s {ns}.temp.moutron matches 3 if score @s {ns}.temp.color matches 15 run fill ~-0.2 ~ ~-0.2 ~0.2 ~ ~0.2 black_stained_glass replace air

# If score reaches life time, kill the entity and remove the block
execute if score @s {ns}.temp.moutron > #life_time {ns}.data run fill ~-0.2 ~ ~-0.2 ~0.2 ~ ~0.2 air replace #{ns}:moutron/glass
execute if score @s {ns}.temp.moutron > #life_time {ns}.data run kill @s
""")

	# /on_glass (as a rider, in the stained glass block under their sheep)
	write_function(f"{path}/on_glass", f"""
# The glass of the map holds no trail marker, as a marker is only summoned inside a sheep
scoreboard players operation #player_id {ns}.id = @s {ns}.id
execute align xyz if entity @e[type=marker,tag={ns}.moutron_marker,scores={{{ns}.id=0..}},predicate=!{ns}:has_same_id,dx=0,dy=0,dz=0] run advancement grant @s only {ns}:visible/106
""")

	# /process_end
	write_function(f"{path}/process_end", f"""
scoreboard players add #process_end {ns}.data 1
function {ns}:modes/_common/process_end/grace

execute if score #process_end {ns}.data matches 1 if score #remaining_players {ns}.data matches 1 as @a[tag=!detached,gamemode=!spectator] at @s run function {ns}:engine/add_win
function {ns}:translations/common/process_end_solo_winner
execute if score #process_end {ns}.data = #end_at {ns}.data as @a[tag=!detached] run gamemode spectator @s
execute if score #process_end {ns}.data = #end_at {ns}.data as @a[tag=!detached] run function {path}/death
execute if score #process_end {ns}.data = #end_at {ns}.data as @a[tag=!detached] run function {ns}:player/trigger/rating/print_current_game

execute if score #process_end {ns}.data matches 200 run function {ns}:engine/restart
""")

	# /second
	write_function(f"{path}/second", f"""
# Classic timer
scoreboard players add #moutron_seconds {ns}.data 1

# Summon sheeps at max speed
execute if score #moutron_seconds {ns}.data matches -7 run scoreboard players set #next_model {ns}.data 0
execute if score #moutron_seconds {ns}.data matches -7 as @a[tag=!detached,gamemode=!spectator] at @s run function {path}/summon_kart
execute if score #moutron_seconds {ns}.data matches ..-1 run scoreboard players operation @e[tag=shopping_kart.kart] shopping_kart.engine = #default_max_engine shopping_kart.data

# Start countdown
execute if score #moutron_seconds {ns}.data matches -5..-1 run function {ns}:sounds/countdown/second
execute if score #moutron_seconds {ns}.data matches 0 run function {ns}:sounds/countdown/go
function {translations}/second

# Increase markers life_time
execute if score #moutron_seconds {ns}.data matches 0.. run scoreboard players add #life_time {ns}.data 3

# XP bar
function {path}/xp_bar
""")

	# /start
	write_function(f"{path}/start", f"""
effect give @a[tag=!detached] weakness infinite 255 true
effect give @a[tag=!detached] saturation infinite 255 true
effect give @a[tag=!detached] resistance infinite 255 true
effect give @a[tag=!detached] night_vision infinite 255 true
function {ns}:utils/set_dynamic_time

## Téléportation des joueurs
scoreboard players set #do_spreadplayers {ns}.data 1
function {ns}:maps/choose_map_for {{id:"moutron", maps:["whity_lab","the_four_elements","arti_ancient_city"]}}
execute if data storage {ns}:main {{map:"whity_lab"}} run function {path}/spread_players/whity_lab

gamerule minecraft:fall_damage false

scoreboard objectives add {ns}.temp.moutron dummy
scoreboard objectives add {ns}.temp.color dummy
scoreboard objectives add {ns}.temp.kill dummy

scoreboard players set #moutron_seconds {ns}.data -8
scoreboard players set #process_end {ns}.data 0
scoreboard players set #life_time {ns}.data 20
""")

	# /stop
	write_function(f"{path}/stop", f"""
scoreboard objectives remove {ns}.temp.moutron
scoreboard objectives remove {ns}.temp.color
scoreboard objectives remove {ns}.temp.kill
""")

	# /summon_kart (brace-heavy: plain string)
	write_function(f"{path}/summon_kart", f"""
# Tag the current player to ride the new kart
tag @s add shopping_kart.owner

# Summon the kart depending on model score
scoreboard players add #next_model {ns}.data 1
execute if score #next_model {ns}.data matches 1 run summon sheep ~ ~1 ~ {{Tags:["shopping_kart.new_kart","shopping_kart.forced_acceleration"],Color:1}}
execute if score #next_model {ns}.data matches 2 run summon sheep ~ ~1 ~ {{Tags:["shopping_kart.new_kart","shopping_kart.forced_acceleration"],Color:2}}
execute if score #next_model {ns}.data matches 3 run summon sheep ~ ~1 ~ {{Tags:["shopping_kart.new_kart","shopping_kart.forced_acceleration"],Color:3}}
execute if score #next_model {ns}.data matches 4 run summon sheep ~ ~1 ~ {{Tags:["shopping_kart.new_kart","shopping_kart.forced_acceleration"],Color:4}}
execute if score #next_model {ns}.data matches 5 run summon sheep ~ ~1 ~ {{Tags:["shopping_kart.new_kart","shopping_kart.forced_acceleration"],Color:5}}
execute if score #next_model {ns}.data matches 6 run summon sheep ~ ~1 ~ {{Tags:["shopping_kart.new_kart","shopping_kart.forced_acceleration"],Color:6}}
execute if score #next_model {ns}.data matches 7 run summon sheep ~ ~1 ~ {{Tags:["shopping_kart.new_kart","shopping_kart.forced_acceleration"],Color:7}}
execute if score #next_model {ns}.data matches 8 run summon sheep ~ ~1 ~ {{Tags:["shopping_kart.new_kart","shopping_kart.forced_acceleration"],Color:8}}
execute if score #next_model {ns}.data matches 9 run summon sheep ~ ~1 ~ {{Tags:["shopping_kart.new_kart","shopping_kart.forced_acceleration"],Color:9}}
execute if score #next_model {ns}.data matches 10 run summon sheep ~ ~1 ~ {{Tags:["shopping_kart.new_kart","shopping_kart.forced_acceleration"],Color:10}}
execute if score #next_model {ns}.data matches 11 run summon sheep ~ ~1 ~ {{Tags:["shopping_kart.new_kart","shopping_kart.forced_acceleration"],Color:11}}
execute if score #next_model {ns}.data matches 12 run summon sheep ~ ~1 ~ {{Tags:["shopping_kart.new_kart","shopping_kart.forced_acceleration"],Color:12}}
execute if score #next_model {ns}.data matches 13 run summon sheep ~ ~1 ~ {{Tags:["shopping_kart.new_kart","shopping_kart.forced_acceleration"],Color:13}}
execute if score #next_model {ns}.data matches 14 run summon sheep ~ ~1 ~ {{Tags:["shopping_kart.new_kart","shopping_kart.forced_acceleration"],Color:14}}
execute if score #next_model {ns}.data matches 15 run summon sheep ~ ~1 ~ {{Tags:["shopping_kart.new_kart","shopping_kart.forced_acceleration"],Color:15}}
execute if score #next_model {ns}.data matches 15 run scoreboard players set #next_model {ns}.data 0

# Apply init functions to new kart
scoreboard players reset #model shopping_kart.data
execute as @e[tag=shopping_kart.new_kart] at @s run function shopping_kart:kart/switch_model/init_functions

# Remove the temporary player tag
tag @s remove shopping_kart.owner
""")

	# /summon_marker (as the kart, positioned at its trail spot)
	write_function(f"{path}/summon_marker", f"""
# Remove jump strength
attribute @s jump_strength base set 0

# Read the kart color and the id of its rider (owner_id = -1 when the kart is empty)
execute store result score #color {ns}.data run data get entity @s Color
scoreboard players set #owner_id {ns}.id -1
execute on passengers if entity @s[type=player] run scoreboard players operation #owner_id {ns}.id = @s {ns}.id

# Summon marker with sheep color
execute unless entity @e[type=marker,tag={ns}.moutron_marker,distance=..0.5] summon marker run function {path}/summoned_marker
""")

	# /summoned_marker (as the freshly summoned trail marker)
	write_function(f"{path}/summoned_marker", f"""
# Add tag, set color, and remember its owner id for the kill detection
tag @s add {ns}.moutron_marker
scoreboard players operation @s {ns}.temp.color = #color {ns}.data
scoreboard players operation @s {ns}.id = #owner_id {ns}.id
""")

	# /tick
	write_function(f"{path}/tick", f"""
## Death system
# At each shopping kart, summon a new marker
execute if score #moutron_seconds {ns}.data matches 0.. as @e[tag=shopping_kart.kart] at @s positioned ~ ~.5 ~ run function {path}/summon_marker

# For each marker, increase their score, place a block and remove it after "life_time" ticks
execute as @e[type=marker,tag={ns}.moutron_marker] at @s run function {path}/marker_tick

# Achievement for riding on top of someone else's trail
execute if score #moutron_seconds {ns}.data matches 0.. unless score #test_mode {ns}.data matches 1 as @e[tag=shopping_kart.kart] at @s positioned ~ ~-0.1 ~ if block ~ ~ ~ #{ns}:moutron/glass on passengers if entity @s[type=player] run function {path}/on_glass

# Force riding the kart
execute as @a[tag=!detached,gamemode=adventure] at @s run ride @s mount @n[tag=shopping_kart.kart,predicate=!{ns}:has_player_passenger]

# If a kart is below 300 for engine, kill it and the player
execute if score #moutron_seconds {ns}.data matches 0.. as @e[tag=shopping_kart.kart,scores={{shopping_kart.engine=..300}}] at @s run function {path}/kill_kart

# Trails duration
scoreboard players operation #temp {ns}.data = #life_time {ns}.data
scoreboard players operation #temp {ns}.data /= #20 {ns}.data
function {translations}/tick
execute unless score #test_mode {ns}.data matches 1 if score #temp {ns}.data matches 15.. run advancement grant @a[tag=!detached,gamemode=adventure] only {ns}:visible/38

# Unknown death
function {ns}:utils/on_death_run_function {{function:"{path}/death"}}

## End game
scoreboard players set #remaining_players {ns}.data 0
execute store result score #remaining_players {ns}.data if entity @a[tag=!detached,gamemode=!spectator]
execute if score #moutron_seconds {ns}.data matches 1.. if score #remaining_players {ns}.data matches ..1 run function {path}/process_end
execute if score #moutron_seconds {ns}.data matches 600.. run function {path}/process_end
""")

	# /xp_bar
	write_time_xp_bar(f"{path}/xp_bar", 600, "#moutron_seconds", "#moutron_seconds")

	# /spread_players/_ensure_spread_whity_lab
	write_function(f"{path}/spread_players/_ensure_spread_whity_lab", """
execute as @a[tag=!detached] at @s if entity @s[y=0,dy=99] run spreadplayers -7949 2051 2 25 under 106 false @s
execute as @a[tag=!detached] at @s if block ~ ~-1 ~ barrier run spreadplayers -7949 2051 2 25 under 106 false @s
""")

	# /spread_players/whity_lab
	write_function(f"{path}/spread_players/whity_lab",
		"\nspreadplayers -7949 2051 2 25 under 106 false @a[tag=!detached]\n\n## Assurance commands\n"
		+ f"function {path}/spread_players/_ensure_spread_whity_lab\n" * 12)

