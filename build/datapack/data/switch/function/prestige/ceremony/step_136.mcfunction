
#> switch:prestige/ceremony/step_136
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 6 run execute as @a[tag=switch.prestige.seated] at @s run playsound item.firecharge.use ambient @s ~ ~ ~ 0.38 0.63
scoreboard players add #ceremony_step switch.data 1

