
#> switch:prestige/ceremony/step_489
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 10 run execute positioned ~ ~20 ~ run particle splash ~ ~1 ~ 2.5 1 2.5 1 400 force @a[tag=switch.prestige.seated]
scoreboard players add #ceremony_step switch.data 1

