
#> switch:prestige/ceremony/step_271
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 7 run execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.chime ambient @s ~ ~ ~ 0.9 1.1892
scoreboard players add #ceremony_step switch.data 1

