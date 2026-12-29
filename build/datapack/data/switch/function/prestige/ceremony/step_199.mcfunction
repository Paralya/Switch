
#> switch:prestige/ceremony/step_199
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 5 run execute as @a[tag=switch.prestige.seated] at @s run playsound block.anvil.land ambient @s ~ ~ ~ 0.35 1.54
scoreboard players add #ceremony_step switch.data 1

