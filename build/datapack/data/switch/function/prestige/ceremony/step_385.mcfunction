
#> switch:prestige/ceremony/step_385
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 3 run data modify storage switch:prestige stage.spin set value 13
scoreboard players add #ceremony_step switch.data 1

