
#> switch:prestige/ceremony/step_579
#
# @within	switch:prestige/ceremony/tick
#

execute if score #level switch.data matches 6.. run function switch:prestige/ceremony/subtitle/recap
execute if score #level switch.data matches 6.. run function switch:prestige/ceremony/clean

scoreboard players add #ceremony_step switch.data 1

