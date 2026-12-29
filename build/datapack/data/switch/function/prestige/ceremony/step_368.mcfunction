
#> switch:prestige/ceremony/step_368
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 6 run particle lava ~ ~8 ~ 0.7 0.1 0.7 0 60 force @a[tag=switch.prestige.seated]
scoreboard players add #ceremony_step switch.data 1

