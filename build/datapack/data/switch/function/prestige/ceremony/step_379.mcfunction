
#> switch:prestige/ceremony/step_379
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 9 run execute as @a[tag=switch.prestige.seated] at @s run playsound entity.lightning_bolt.impact ambient @s ~ ~ ~ 0.22 1.05
scoreboard players add #ceremony_step switch.data 1

