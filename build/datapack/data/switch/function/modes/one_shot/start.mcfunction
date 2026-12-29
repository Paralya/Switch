
#> switch:modes/one_shot/start
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:modes/one_shot/calls/start
#

function switch:utils/set_dynamic_time

gamerule minecraft:fall_damage false
gamerule minecraft:keep_inventory true
gamerule minecraft:show_death_messages true
effect give @a[tag=!detached] regeneration 5 255 true
effect give @a[tag=!detached] resistance 6 255 true
effect give @a[tag=!detached] slowness 6 255 true
effect give @a[tag=!detached] blindness 4 255 true

## Téléportation des joueurs
function switch:maps/choose_map_for {id:"one_shot", maps:["friends_pvpbox_hills","jn_one_in_the_chamber_1","jn_one_in_the_chamber_2"]}
function switch:modes/one_shot/translations/start

scoreboard objectives add switch.temp.damages dummy

scoreboard players set #goal switch.data 18
execute if score #squads switch.competitive matches 1 run function switch:modes/one_shot/raise_goal
scoreboard objectives add switch.temp.kills playerKillCount {"text":"[Goal: ","color":"#FFA600","extra":[{"score":{"name":"#goal","objective":"switch.data"}}," Kills]"]}
scoreboard objectives setdisplay sidebar switch.temp.kills
scoreboard objectives add switch.temp.streak playerKillCount
scoreboard objectives add switch.temp.since_death minecraft.custom:minecraft.time_since_death

scoreboard players set #remaining_time switch.data 591
scoreboard players set #one_shot_seconds switch.data -1
scoreboard players set #one_shot_ticks switch.data 0
scoreboard players set #process_end switch.data 0
scoreboard players set #winner switch.data 0

# donner blindness et slownees pendant 5 secondes
effect give @a[tag=!detached] blindness 5 2 true
effect give @a[tag=!detached] slowness 5 2 true
effect give @a[tag=!detached] resistance infinite 0 true

# Summon 64 markers for respawn system, unless the map has no place for the first one
scoreboard players set #respawn_marker_count switch.data 0
scoreboard players set #spread_found switch.data 1
execute summon marker run function switch:modes/one_shot/respawn/spawn_marker
execute if score #spread_found switch.data matches 1 as @e[limit=2] as @e[limit=2] as @e[limit=2] as @e[limit=2] as @e[limit=2] as @e[limit=2] summon marker run function switch:modes/one_shot/respawn/spawn_marker

# Make players spawn
execute as @a[tag=!detached] run function switch:modes/one_shot/respawn/main

