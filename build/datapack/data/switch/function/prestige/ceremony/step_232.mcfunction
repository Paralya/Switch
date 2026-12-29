
#> switch:prestige/ceremony/step_232
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 if score #level switch.data matches 5 run execute as @e[type=block_display,tag=switch.prestige.chain_3,distance=..8] run data modify entity @s block_state set value "copper_chain"
scoreboard players add #ceremony_step switch.data 1

