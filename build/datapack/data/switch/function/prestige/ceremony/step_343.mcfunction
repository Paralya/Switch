
#> switch:prestige/ceremony/step_343
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 5 run kill @e[type=block_display,tag=switch.prestige.stage]
scoreboard players add #ceremony_step switch.data 1

