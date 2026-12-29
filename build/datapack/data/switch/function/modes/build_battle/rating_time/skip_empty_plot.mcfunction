
#> switch:modes/build_battle/rating_time/skip_empty_plot
#
# @executed	as @a[tag=detached,scores={switch.temp.to_rate=1}]
#
# @within	switch:modes/build_battle/rating_time/find_player [ as @a[tag=detached,scores={switch.temp.to_rate=1}] ]
#

scoreboard players operation #player_id switch.temp.id = @s switch.temp.id
execute at @e[type=marker,tag=switch.build_battle_marker,predicate=switch:has_same_temp_id] positioned ~5 ~ ~5 if blocks ~ ~7 ~ ~37 ~21 ~37 ~ ~60 ~ all if blocks ~ ~22 ~ ~37 ~36 ~37 ~ ~60 ~ all if blocks ~ ~6 ~ ~36 ~6 ~37 ~1 ~6 ~ all unless entity @e[type=!player,type=!marker,type=!item,dx=37,dy=36,dz=37] run scoreboard players set @s switch.temp.to_rate 0

