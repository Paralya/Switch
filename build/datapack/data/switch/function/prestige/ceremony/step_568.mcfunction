
#> switch:prestige/ceremony/step_568
#
# @within	switch:prestige/ceremony/tick
#

execute if score #level switch.data matches 6.. run function switch:prestige/ceremony/subtitle/bonus
scoreboard players add #ceremony_step switch.data 1

