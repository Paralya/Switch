
#> switch:modes/build_battle/rating_time/give_points
#
# @executed	as @e[type=marker,tag=switch.marker_temp]
#
# @within	switch:modes/build_battle/rating_time/time_up [ as @e[type=marker,tag=switch.marker_temp] ]
#

scoreboard players operation #player_id switch.temp.id = @s switch.temp.id
scoreboard players set @s switch.temp.points 0
scoreboard players operation @s switch.temp.points += @a[tag=!detached,gamemode=!spectator,predicate=!switch:has_same_temp_id] switch.temp.rating_vote
scoreboard players operation #build_points switch.data = @s switch.temp.points
scoreboard players operation @a[predicate=switch:has_same_temp_id] switch.temp.points = @s switch.temp.points
execute unless score #test_mode switch.data matches 1 if entity @a[tag=!detached,predicate=!switch:has_same_temp_id,scores={switch.temp.rating_vote=12}] run advancement grant @a[predicate=switch:has_same_temp_id] only switch:visible/49

