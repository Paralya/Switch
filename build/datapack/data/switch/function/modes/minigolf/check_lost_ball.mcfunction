
#> switch:modes/minigolf/check_lost_ball
#
# @executed	as @a[scores={switch.alive=1},predicate=!golf_ball:has_vehicle] & at @s
#
# @within	switch:modes/minigolf/tick [ as @a[scores={switch.alive=1},predicate=!golf_ball:has_vehicle] & at @s ]
#

# Check if the ball is really lost
execute as @e[tag=golf_ball.display] at @s run function golf_ball:ball/ride_vehicle_macro with entity @s item.components."minecraft:profile"
scoreboard players set #success switch.data 0
execute on vehicle run scoreboard players set #success switch.data 1
execute if score #success switch.data matches 1 run return 1

# Finished (the in_hole tag is tracked while riding, as the ball kill may dismount the player beside the hole)
scoreboard players set #finished switch.data 0
execute if entity @s[tag=switch.in_hole] run scoreboard players set #finished switch.data 1
execute positioned over world_surface if block ~ ~-1 ~ barrier if entity @s[distance=..5] run scoreboard players set #finished switch.data 1
execute if block ~ ~-1 ~ barrier run scoreboard players set #finished switch.data 1
execute if block ~ ~-2 ~ barrier run scoreboard players set #finished switch.data 1
execute if block ~ ~-3 ~ barrier run scoreboard players set #finished switch.data 1
execute if block ~ ~-4 ~ barrier run scoreboard players set #finished switch.data 1
tag @s remove switch.in_hole
execute if score #finished switch.data matches 1 run scoreboard players operation @s switch.alive = #minigolf_seconds switch.data
execute if score #squads switch.competitive matches 1 run function switch:competitive/squads/turns/finish
# A group that gave up holds no stroke either, or those who left it the ball would win with theirs
execute if score #squads switch.competitive matches 1 unless score #process_end switch.data matches 1.. if score #finished switch.data matches 0 run scoreboard players set @a[tag=!detached,predicate=switch:competitive/same_group] golf_ball.shots 0
execute if score #squads switch.competitive matches 1 unless score #process_end switch.data matches 1.. if score #finished switch.data matches 0 run scoreboard players set @a[tag=!detached,predicate=switch:competitive/same_group] switch.competitive.shared 0
execute unless score #test_mode switch.data matches 1 unless score #squads switch.competitive matches 1 if score #finished switch.data matches 1 if score @s golf_ball.shots matches ..5 run advancement grant @s only switch:visible/48

# Gave up
function switch:modes/minigolf/translations/check_lost_ball
execute if score #finished switch.data matches 0 run scoreboard players reset @s golf_ball.shots
execute if score #finished switch.data matches 0 run scoreboard players reset @s switch.alive

# Spec
gamemode spectator @s

