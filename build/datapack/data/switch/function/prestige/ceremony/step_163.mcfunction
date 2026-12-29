
#> switch:prestige/ceremony/step_163
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 5 run function switch:prestige/stage/chains/settle_1
scoreboard players add #ceremony_step switch.data 1

