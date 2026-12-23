
#> switch:competitive/auction/sale/sold/step_28
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/sale/sold/tick
#

execute as @a[tag=!detached] at @s run playsound block.note_block.bell ambient @s ~ ~ ~ 0.6 1.3348
scoreboard players add #auction_sold_step switch.data 1

