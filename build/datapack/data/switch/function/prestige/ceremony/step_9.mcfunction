
#> switch:prestige/ceremony/step_9
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 run function switch:prestige/stage/relics
scoreboard players add #ceremony_step switch.data 1

