
#> switch:prestige/ceremony/step_262
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 6 run execute as @a[tag=switch.prestige.seated] at @s run playsound block.lava.pop ambient @s ~ ~ ~ 1 0.9
scoreboard players add #ceremony_step switch.data 1

