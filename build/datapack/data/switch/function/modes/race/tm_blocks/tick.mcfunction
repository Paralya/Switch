
#> switch:modes/race/tm_blocks/tick
#
# @executed	at @s
#
# @within	switch:modes/race/tick [ at @s ]
#

## Walls: a head-on hit drops the engine to 100, and one pushed against a wall never climbs back to 500
execute if score @s switch.temp.engine matches 500.. if score @s shopping_kart.engine matches ..250 on passengers if entity @s[type=player] run function switch:modes/race/wall_hit
scoreboard players operation @s switch.temp.engine = @s shopping_kart.engine

## Out of map
execute if block ~ ~-1 ~ barrier if block ~ ~-2 ~ structure_void run function switch:modes/race/out_of_map

## Trackmania blocks
execute if score @s switch.effects.timer matches 1.. run scoreboard players remove @s switch.effects.timer 1

execute unless block ~ ~-1 ~ #minecraft:wool run return 0

# A block does not act again on a kart before its timer ends
scoreboard players set #recent_effect switch.data 0
execute if score @s switch.effects.timer matches 1.. run scoreboard players operation #recent_effect switch.data = @s switch.effects.last
execute if block ~ ~-1 ~ lime_wool unless score #recent_effect switch.data matches 1 if entity @e[tag=switch.tm_blocks.reset,distance=..4] run return run function switch:modes/race/tm_blocks/reset
execute if block ~ ~-1 ~ red_wool unless score #recent_effect switch.data matches 2 if entity @e[tag=switch.tm_blocks.engine_off,distance=..4] run return run function switch:modes/race/tm_blocks/engine_off
execute if block ~ ~-1 ~ purple_wool unless score #recent_effect switch.data matches 3 if entity @e[tag=switch.tm_blocks.no_steering,distance=..4] run return run function switch:modes/race/tm_blocks/no_steering
execute if block ~ ~-1 ~ blue_wool unless score #recent_effect switch.data matches 4 if entity @e[tag=switch.tm_blocks.cruise_control,distance=..4] run return run function switch:modes/race/tm_blocks/cruise_control
execute if block ~ ~-1 ~ orange_wool unless score #recent_effect switch.data matches 5 if entity @e[tag=switch.tm_blocks.reactor_boost,distance=..4] run return run function switch:modes/race/tm_blocks/reactor_boost
execute if block ~ ~-1 ~ light_blue_wool unless score #recent_effect switch.data matches 6 if entity @e[tag=switch.tm_blocks.no_grip,distance=..4] run return run function switch:modes/race/tm_blocks/no_grip

