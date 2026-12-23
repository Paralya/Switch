
#> switch:competitive/auction/opening/step_113
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/opening/tick
#

execute as @a[tag=!detached] at @s run playsound item.trident.riptide_1 ambient @s ~ ~ ~ 0.5 1.2
scoreboard players add #auction_opening_step switch.data 1

