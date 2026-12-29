
#> switch:prestige/ceremony/step_347
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 unless score #level switch.data matches 1 unless score #level switch.data matches 2 unless score #level switch.data matches 3 unless score #level switch.data matches 4 unless score #level switch.data matches 5 unless score #level switch.data matches 7 unless score #level switch.data matches 8 unless score #level switch.data matches 10 run kill @e[type=block_display,tag=switch.prestige.slab]
scoreboard players add #ceremony_step switch.data 1

