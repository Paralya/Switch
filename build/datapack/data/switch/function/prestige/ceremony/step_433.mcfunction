
#> switch:prestige/ceremony/step_433
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 unless score #level switch.data matches 3 unless score #level switch.data matches 6 unless score #level switch.data matches 7 unless score #level switch.data matches 10 run function switch:prestige/stage/return/12
scoreboard players add #ceremony_step switch.data 1

