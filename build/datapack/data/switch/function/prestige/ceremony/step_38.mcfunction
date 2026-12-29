
#> switch:prestige/ceremony/step_38
#
# @within	switch:prestige/ceremony/tick
#

execute in minecraft:overworld positioned 0.5 69 0.5 unless score #level switch.data matches 1 unless score #level switch.data matches 2 unless score #level switch.data matches 3 unless score #level switch.data matches 4 unless score #level switch.data matches 5 unless score #level switch.data matches 7 unless score #level switch.data matches 8 unless score #level switch.data matches 10 run execute at @e[type=mannequin,tag=switch.prestige.body,distance=..48] run summon block_display ~-0.5 ~-0.5 ~-0.5 {Tags:["switch.prestige.stage","switch.prestige.slab"],block_state:"stone_brick_slab",brightness:{sky:12,block:12}}
scoreboard players add #ceremony_step switch.data 1

