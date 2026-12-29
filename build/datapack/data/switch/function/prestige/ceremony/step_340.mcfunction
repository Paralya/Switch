
#> switch:prestige/ceremony/step_340
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 unless score #level switch.data matches 1 unless score #level switch.data matches 2 unless score #level switch.data matches 4 unless score #level switch.data matches 5 unless score #level switch.data matches 7 unless score #level switch.data matches 8 unless score #level switch.data matches 9 unless score #level switch.data matches 10 run scoreboard players set #lift_left switch.data 80
scoreboard players add #ceremony_step switch.data 1

