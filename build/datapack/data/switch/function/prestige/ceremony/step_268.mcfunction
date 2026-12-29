
#> switch:prestige/ceremony/step_268
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 9 run execute as @a[tag=switch.prestige.seated] at @s run playsound entity.lightning_bolt.thunder ambient @s ~ ~ ~ 0.31000000000000005 0.75
scoreboard players add #ceremony_step switch.data 1

