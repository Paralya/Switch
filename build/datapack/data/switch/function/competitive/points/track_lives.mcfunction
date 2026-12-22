
#> switch:competitive/points/track_lives
#
# @within	switch:competitive/points/tick
#

scoreboard players set @a[tag=!detached,scores={switch.temp.lives=1..,switch.competitive.out=1..}] switch.competitive.out 0
execute as @a[tag=!detached,scores={switch.competitive.out=0}] unless score @s switch.temp.lives matches 1.. run scoreboard players operation @s switch.competitive.out = #game_ticks switch.data

