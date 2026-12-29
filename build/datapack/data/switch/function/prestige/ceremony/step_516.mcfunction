
#> switch:prestige/ceremony/step_516
#
# @within	switch:prestige/ceremony/tick
#

execute if score #level switch.data matches ..5 run function switch:prestige/ceremony/subtitle/reaches_bonus
scoreboard players add #ceremony_step switch.data 1

