
#> switch:competitive/auction/sale/sold/step_12
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/sale/sold/tick
#

execute as @a[tag=!detached] at @s run playsound block.anvil.land ambient @s ~ ~ ~ 0.5 0.7
execute as @a[tag=!detached] at @s run playsound item.mace.smash_ground_heavy ambient @s ~ ~ ~ 1 0.9
execute as @a[tag=!detached] at @s run playsound block.bell.use ambient @s ~ ~ ~ 1 1
scoreboard players add #auction_sold_step switch.data 1

