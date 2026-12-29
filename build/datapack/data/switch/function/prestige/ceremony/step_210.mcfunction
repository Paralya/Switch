
#> switch:prestige/ceremony/step_210
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 10 run execute as @a[tag=switch.prestige.seated] at @s run playsound ambient.underwater.loop.additions.rare ambient @s ~ ~ ~ 0.7 1
scoreboard players add #ceremony_step switch.data 1

