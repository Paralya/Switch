
#> switch:prestige/ceremony/step_280
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 4 run function switch:prestige/stage/collapse/rise_3_0
scoreboard players add #ceremony_step switch.data 1

