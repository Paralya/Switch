
#> switch:prestige/ceremony/step_48
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 8 run function switch:prestige/stage/constellation/sit
scoreboard players add #ceremony_step switch.data 1

