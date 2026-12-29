
#> switch:prestige/ceremony/step_444
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 3 run function switch:prestige/stage/zenith/swallow/17
scoreboard players add #ceremony_step switch.data 1

