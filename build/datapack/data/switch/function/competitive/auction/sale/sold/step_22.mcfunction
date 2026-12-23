
#> switch:competitive/auction/sale/sold/step_22
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/sale/sold/tick
#

execute as @a[tag=!detached] at @s run playsound item.trident.riptide_1 ambient @s ~ ~ ~ 0.4 1.4
scoreboard players add #auction_sold_step switch.data 1

