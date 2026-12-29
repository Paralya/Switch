
#> switch:prestige/ceremony/step_578
#
# @within	switch:prestige/ceremony/tick
#

execute if score #level switch.data matches 6.. as @a[tag=switch.prestige.seated] at @s run function switch:prestige/ceremony/viewer/return
execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 6.. run function switch:prestige/stage/clear

scoreboard players add #ceremony_step switch.data 1

