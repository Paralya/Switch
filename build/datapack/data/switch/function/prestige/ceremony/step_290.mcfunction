
#> switch:prestige/ceremony/step_290
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 7 run function switch:prestige/stage/mirror/scatter/26
scoreboard players add #ceremony_step switch.data 1

