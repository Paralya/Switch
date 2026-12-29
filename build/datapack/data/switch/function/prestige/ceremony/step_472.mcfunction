
#> switch:prestige/ceremony/step_472
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 positioned ~ ~20 ~ run function switch:prestige/stage/implode
scoreboard players add #ceremony_step switch.data 1

