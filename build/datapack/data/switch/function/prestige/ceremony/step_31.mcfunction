
#> switch:prestige/ceremony/step_31
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 5 run execute as @e[type=mannequin,tag=switch.prestige.body,distance=..48] run data merge entity @s {pose:"crouching"}
scoreboard players add #ceremony_step switch.data 1

