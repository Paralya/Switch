
#> switch:prestige/ceremony/step_499
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 positioned ~ ~20 ~ run function switch:prestige/stage/fireworks with storage switch:prestige ceremony
scoreboard players add #ceremony_step switch.data 1

