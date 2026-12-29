
#> switch:prestige/ceremony/step_142
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 10 run execute at @e[type=mannequin,tag=switch.prestige.body,distance=..48] run particle bubble ~ ~1 ~ 0.3 0.5 0.3 0.45 90 force @a[tag=switch.prestige.seated]
scoreboard players add #ceremony_step switch.data 1

