
#> switch:competitive/auction/sale/sold/step_25
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/sale/sold/tick
#

execute as @a[tag=!detached] at @s run playsound block.note_block.bell ambient @s ~ ~ ~ 0.6 0.8909
scoreboard players add #auction_sold_step switch.data 1

