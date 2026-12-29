
#> switch:prestige/ceremony/step_446
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 8 run execute as @a[tag=switch.prestige.seated] at @s run playsound block.note_block.chime ambient @s ~ ~ ~ 0.8 0.7492
scoreboard players add #ceremony_step switch.data 1

