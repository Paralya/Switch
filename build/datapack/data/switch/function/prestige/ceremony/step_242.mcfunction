
#> switch:prestige/ceremony/step_242
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 6 run function switch:prestige/stage/phoenix/erupt/30
scoreboard players add #ceremony_step switch.data 1

