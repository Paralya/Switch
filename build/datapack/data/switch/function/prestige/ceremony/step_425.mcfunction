
#> switch:prestige/ceremony/step_425
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 7 run execute as @a[tag=switch.prestige.seated] at @s run playsound block.amethyst_cluster.break ambient @s ~ ~ ~ 1 0.8
scoreboard players add #ceremony_step switch.data 1

