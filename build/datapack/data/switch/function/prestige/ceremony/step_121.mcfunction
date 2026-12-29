
#> switch:prestige/ceremony/step_121
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 1 run execute as @a[tag=switch.prestige.seated] at @s run playsound block.amethyst_cluster.break ambient @s ~ ~ ~ 1 1.2
scoreboard players add #ceremony_step switch.data 1

