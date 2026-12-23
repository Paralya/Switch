
#> switch:competitive/auction/sale/unsold/step_0
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/sale/unsold/tick
#

execute as @a[tag=!detached] at @s run playsound item.trident.riptide_1 ambient @s ~ ~ ~ 0.35 0.8
scoreboard players add #auction_unsold_step switch.data 1

