
#> switch:competitive/auction/opening/step_66
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/opening/tick
#

execute as @a[tag=!detached] at @s run playsound block.vault.eject_item ambient @s ~ ~ ~ 0.8 1.2
scoreboard players add #auction_opening_step switch.data 1

