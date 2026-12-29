
#> switch:prestige/ceremony/step_260
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 5 run execute as @a[tag=switch.prestige.seated] at @s run playsound block.anvil.land ambient @s ~ ~ ~ 0.35 1.6600000000000001
scoreboard players add #ceremony_step switch.data 1

