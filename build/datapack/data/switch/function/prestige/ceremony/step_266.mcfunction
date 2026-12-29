
#> switch:prestige/ceremony/step_266
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 7 run execute as @a[tag=switch.prestige.seated] at @s run playsound block.beacon.activate ambient @s ~ ~ ~ 0.8 1.5
scoreboard players add #ceremony_step switch.data 1

