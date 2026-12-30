
#> switch:modes/race/wall_hit
#
# @executed	at @s
#
# @within	switch:modes/race/tm_blocks/tick
#

scoreboard players add @s switch.temp.walls 1
execute if score @s switch.temp.walls matches 10 unless score #test_mode switch.data matches 1 run advancement grant @s only switch:visible/103

