
#> switch:prestige/ceremony/step_156
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 4 run execute as @a[tag=switch.prestige.seated] at @s run playsound entity.zombie.break_wooden_door ambient @s ~ ~ ~ 0.21000000000000002 0.6000000000000001
scoreboard players add #ceremony_step switch.data 1

