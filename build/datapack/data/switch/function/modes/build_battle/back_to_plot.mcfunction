
#> switch:modes/build_battle/back_to_plot
#
# @executed	in switch:build_battle
#
# @within	switch:modes/build_battle/joined
#

scoreboard players operation #player_id switch.temp.id = @s switch.temp.id

# Theme vote, whose papers and lack of gravity stay on a player who leaves
execute if score #build_battle_state switch.data matches 0 run gamemode adventure @s
execute if score #build_battle_state switch.data matches 0 run attribute @s minecraft:gravity base set 0.0
execute if score #build_battle_state switch.data matches 1.. run attribute @s minecraft:gravity base reset
execute if score #build_battle_state switch.data matches 1.. if entity @s[gamemode=adventure] run function switch:cosmetics/hats/clear_inventory

# Building time
execute if score #build_battle_state switch.data matches 1..2 run gamemode creative @s
execute if score #build_battle_state switch.data matches ..1 at @e[type=marker,tag=switch.build_battle_marker,predicate=switch:has_same_temp_id] positioned ~1 ~ ~1 unless entity @s[dx=45,dy=36,dz=45] run tp @s ~23 ~18.69 ~23 135 0

# Rating time: their build waits for its turn unless it was rated, the points then being on their plot
execute if score #build_battle_state switch.data matches 2 run scoreboard players set @s switch.temp.rating_vote 6
execute if score #build_battle_state switch.data matches 2 unless score @s switch.temp.to_rate matches 1.. run scoreboard players set @s switch.temp.to_rate 1
execute if score #build_battle_state switch.data matches 2 as @e[type=marker,tag=switch.build_battle_marker,predicate=switch:has_same_temp_id] if score @s switch.temp.points matches 0.. run scoreboard players operation @a[predicate=switch:has_same_temp_id] switch.temp.points = @s switch.temp.points

execute if score #build_battle_state switch.data matches 3.. run gamemode spectator @s

