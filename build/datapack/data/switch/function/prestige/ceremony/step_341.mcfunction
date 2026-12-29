
#> switch:prestige/ceremony/step_341
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 3 run execute as @e[type=mannequin,tag=switch.prestige.body,distance=..48] at @s run rotate @s 180 -84
scoreboard players add #ceremony_step switch.data 1

