
#> switch:competitive/auction/sale/sold/step_13
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/sale/sold/tick
#

execute as @a[tag=!detached] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.3 0.8909
execute as @a[tag=!detached] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.3 1.1225
execute as @a[tag=!detached] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.3 1.3348
execute as @a[tag=!detached] at @s run playsound block.note_block.bass ambient @s ~ ~ ~ 0.6 0.8909
scoreboard players add #auction_sold_step switch.data 1

