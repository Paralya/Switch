
#> switch:prestige/ceremony/step_509
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 10 run execute as @a[tag=switch.prestige.seated] at @s run playsound entity.generic.splash ambient @s ~ ~ ~ 1 0.7
scoreboard players add #ceremony_step switch.data 1

