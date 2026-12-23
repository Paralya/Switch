
#> switch:competitive/auction/opening/step_106
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/opening/tick
#

execute as @a[tag=!detached] at @s run playsound block.note_block.bell ambient @s ~ ~ ~ 0.7 0.8909
execute as @a[tag=!detached] at @s run playsound block.note_block.bell ambient @s ~ ~ ~ 0.7 1.1225
execute as @a[tag=!detached] at @s run playsound block.note_block.bell ambient @s ~ ~ ~ 0.7 1.3348
scoreboard players add #auction_opening_step switch.data 1

