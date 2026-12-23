
#> switch:competitive/auction/opening/step_137
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/opening/tick
#

execute as @a[tag=!detached] at @s run playsound block.heavy_core.place ambient @s ~ ~ ~ 1 0.6
execute as @a[tag=!detached] at @s run playsound block.bell.use ambient @s ~ ~ ~ 0.8 0.8
execute as @a[tag=!detached] at @s run playsound item.mace.smash_ground ambient @s ~ ~ ~ 0.6 0.8
scoreboard players add #auction_opening_step switch.data 1

