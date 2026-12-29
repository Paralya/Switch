
#> switch:prestige/ceremony/step_301
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 10 run function switch:prestige/stage/depths/adrift/50
scoreboard players add #ceremony_step switch.data 1

