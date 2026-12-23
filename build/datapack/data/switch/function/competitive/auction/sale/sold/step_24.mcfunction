
#> switch:competitive/auction/sale/sold/step_24
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/sale/sold/tick
#

execute as @a[tag=!detached] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.3 1.1225
execute as @a[tag=!detached] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.3 1.3348
execute as @a[tag=!detached] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.3 1.7818
scoreboard players add #auction_sold_step switch.data 1

