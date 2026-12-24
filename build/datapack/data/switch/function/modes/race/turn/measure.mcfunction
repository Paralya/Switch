
#> switch:modes/race/turn/measure
#
# @executed	as @e[tag=switch.vehicle]
#
# @within	switch:modes/race/turn/tick [ as @e[tag=switch.vehicle] ]
#

execute store result score #place switch.competitive run data get entity @s Pos[0] 1000
scoreboard players operation #moved switch.competitive = #place switch.competitive
scoreboard players operation #moved switch.competitive -= @s switch.competitive.boat_place_x
scoreboard players operation @s switch.competitive.boat_place_x = #place switch.competitive
execute unless score #moved switch.competitive matches -5000..5000 run scoreboard players set #moved switch.competitive 0
scoreboard players operation #moved switch.competitive -= @s switch.competitive.boat_speed_x
scoreboard players operation #moved switch.competitive /= #4 switch.data
scoreboard players operation @s switch.competitive.boat_speed_x += #moved switch.competitive
execute store result score #place switch.competitive run data get entity @s Pos[2] 1000
scoreboard players operation #moved switch.competitive = #place switch.competitive
scoreboard players operation #moved switch.competitive -= @s switch.competitive.boat_place_z
scoreboard players operation @s switch.competitive.boat_place_z = #place switch.competitive
execute unless score #moved switch.competitive matches -5000..5000 run scoreboard players set #moved switch.competitive 0
scoreboard players operation #moved switch.competitive -= @s switch.competitive.boat_speed_z
scoreboard players operation #moved switch.competitive /= #4 switch.data
scoreboard players operation @s switch.competitive.boat_speed_z += #moved switch.competitive

