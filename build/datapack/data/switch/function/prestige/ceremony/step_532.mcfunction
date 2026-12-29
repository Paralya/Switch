
#> switch:prestige/ceremony/step_532
#
# @within	switch:prestige/ceremony/tick
#

execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.45 0.7937
execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.45 1.0
execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.trumpet ambient @s ~ ~ ~ 0.45 1.1892
scoreboard players add #ceremony_step switch.data 1

