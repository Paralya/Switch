
#> switch:competitive/auction/opening/step_147
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/opening/tick
#

execute as @a[tag=!detached] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.25 0.8909
execute as @a[tag=!detached] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.25 1.1225
execute as @a[tag=!detached] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.25 1.3348
execute as @a[tag=!detached] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.25 1.7818
scoreboard players add #auction_opening_step switch.data 1

