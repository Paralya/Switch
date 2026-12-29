
#> switch:prestige/ceremony/step_140
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 9 run execute as @a[tag=switch.prestige.seated] at @s run playsound entity.lightning_bolt.impact ambient @s ~ ~ ~ 0.44999999999999996 0.8
scoreboard players add #ceremony_step switch.data 1

