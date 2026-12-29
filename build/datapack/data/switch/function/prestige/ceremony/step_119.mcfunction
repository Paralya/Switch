
#> switch:prestige/ceremony/step_119
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 unless score #level switch.data matches 2 unless score #level switch.data matches 3 unless score #level switch.data matches 4 unless score #level switch.data matches 5 unless score #level switch.data matches 6 unless score #level switch.data matches 7 unless score #level switch.data matches 8 unless score #level switch.data matches 10 run execute at @e[type=mannequin,tag=switch.prestige.body,distance=..48] run particle end_rod ~ ~1.2 ~ 0.3 0.6 0.3 0.1 30 force @a[tag=switch.prestige.seated]
scoreboard players add #ceremony_step switch.data 1

