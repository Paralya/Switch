
#> switch:modes/race/start
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:modes/race/calls/start
#

scoreboard players set @a[tag=!detached] switch.alive 1

effect give @a[tag=!detached] saturation infinite 255 true
effect give @a[tag=!detached] regeneration infinite 255 true
effect give @a[tag=!detached] resistance infinite 255 true
execute as @a[tag=!detached] run attribute @s gravity base set 0
function switch:utils/set_dynamic_time

gamerule minecraft:fall_damage false

function switch:modes/race/translations/start

# Setup starting variables
scoreboard players set #can_vote switch.data 1
scoreboard players set #remaining_time switch.data 608
scoreboard players set #race_seconds switch.data -8
scoreboard players set #race_ticks switch.data 0
scoreboard players set #process_end switch.data 0
scoreboard players set #detect_end switch.data 0

function switch:modes/_common/racing_start_setup

## Téléportation des joueurs + give d'items
scoreboard players set #dont_regenerate switch.data 1
execute unless data storage switch:main {current_variant:"boat"} run function switch:maps/choose_map_for {id:"race_kart", maps:["bowser_castle","snow_travel","mario_circuit","plains_routine","sakura_land","hills_land","airship_fortress","dk_mountain","clock_circuit"]}
execute if data storage switch:main {current_variant:"boat"} run function switch:maps/choose_map_for {id:"race_boat", maps:["boat_race_1","boat_race_2"]}

# Keep the start line loaded: the intro camera can fly too far from it, and a kart summoned on unloaded ground is never set up
execute at @a[tag=!detached,tag=!switch.watcher] run forceload add ~ ~
execute at @a[tag=!detached,tag=!switch.watcher] run summon marker ~ ~ ~ {Tags:["switch.start_line"]}
schedule function switch:modes/race/give_items 1s
schedule function switch:modes/race/post_load 9s

# Get the map type (shopping kart = 0, boat = 1, etc.)
scoreboard players set #map_type switch.data 0
execute if data storage switch:main {map:"boat_race_1"} run scoreboard players set #map_type switch.data 1
execute if data storage switch:main {map:"boat_race_2"} run scoreboard players set #map_type switch.data 1

# Record of the map
function switch:modes/race/record_tellraw with storage switch:main

execute if score #squads switch.competitive matches 1 run function switch:modes/race/turn/begin

