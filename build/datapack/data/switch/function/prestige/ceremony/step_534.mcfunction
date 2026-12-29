
#> switch:prestige/ceremony/step_534
#
# @within	switch:prestige/ceremony/tick
#

execute if score #level switch.data matches 6.. run function switch:prestige/ceremony/subtitle/reaches
scoreboard players add #ceremony_step switch.data 1

