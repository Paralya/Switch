
#> switch:prestige/ceremony/step_383
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 3 run tag @e[type=item_display,tag=switch.prestige.relic,distance=..48] remove switch.prestige.anchored
scoreboard players add #ceremony_step switch.data 1

