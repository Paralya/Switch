
#> switch:prestige/ceremony/step_543
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 9 run execute as @a[tag=switch.prestige.seated] at @s run playsound entity.lightning_bolt.thunder ambient @s ~ ~ ~ 0.14 0.6
scoreboard players add #ceremony_step switch.data 1

