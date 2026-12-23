
#> switch:competitive/auction/sale/sold/step_19
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/sale/sold/tick
#

execute as @a[tag=!detached] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.3 1.0
execute as @a[tag=!detached] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.3 1.1892
execute as @a[tag=!detached] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.3 1.4983
scoreboard players add #auction_sold_step switch.data 1

