
#> switch:prestige/ceremony/step_101
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 1 run item replace entity @e[type=mannequin,tag=switch.prestige.body,distance=..48] weapon.mainhand with air
scoreboard players add #ceremony_step switch.data 1

