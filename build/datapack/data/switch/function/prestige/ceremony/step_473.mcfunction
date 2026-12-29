
#> switch:prestige/ceremony/step_473
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 1 run kill @e[type=item_display,tag=switch.prestige.gift,distance=..48]
scoreboard players add #ceremony_step switch.data 1

