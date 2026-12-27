
#> switch:prestige/ceremony/step_73
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 positioned ~ ~20 ~ run function switch:prestige/stage/settle with storage switch:prestige formation
scoreboard players add #ceremony_step switch.data 1

