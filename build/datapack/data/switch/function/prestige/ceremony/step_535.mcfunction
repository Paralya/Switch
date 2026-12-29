
#> switch:prestige/ceremony/step_535
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 4 run function switch:prestige/stage/collapse/blast_11
scoreboard players add #ceremony_step switch.data 1

