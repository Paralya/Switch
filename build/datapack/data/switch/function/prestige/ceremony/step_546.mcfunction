
#> switch:prestige/ceremony/step_546
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 8 run execute as @a[tag=switch.prestige.seated] at @s run playsound block.amethyst_block.chime ambient @s ~ ~ ~ 0.5 1.5
scoreboard players add #ceremony_step switch.data 1

