
#> switch:prestige/ceremony/step_7
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 1 run function switch:prestige/stage/offering/offer
scoreboard players add #ceremony_step switch.data 1

