
#> switch:prestige/ceremony/step_249
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 10 run function switch:prestige/stage/depths/adrift/34
scoreboard players add #ceremony_step switch.data 1

