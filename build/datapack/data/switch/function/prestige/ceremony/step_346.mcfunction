
#> switch:prestige/ceremony/step_346
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 5 run execute as @a[tag=switch.prestige.seated] at @s run playsound entity.wind_charge.wind_burst ambient @s ~ ~ ~ 0.8 0.8
scoreboard players add #ceremony_step switch.data 1

