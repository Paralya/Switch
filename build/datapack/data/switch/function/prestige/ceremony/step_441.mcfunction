
#> switch:prestige/ceremony/step_441
#
# @within	switch:prestige/ceremony/tick
#

execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.harp ambient @s ~ ~ ~ 0.9 1.1892
execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.snare ambient @s ~ ~ ~ 0.5 0.7937
scoreboard players add #ceremony_step switch.data 1

