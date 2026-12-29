
#> switch:prestige/ceremony/step_573
#
# @within	switch:prestige/ceremony/tick
#

execute if score #level switch.data matches ..5 run function switch:prestige/ceremony/subtitle/recap
execute if score #level switch.data matches ..5 run function switch:prestige/ceremony/clean

scoreboard players add #ceremony_step switch.data 1

