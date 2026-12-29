
#> switch:prestige/stage/chains/fall_2
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5
#
# @within	switch:prestige/ceremony/step_194 [ in minecraft:overworld & positioned 0.5 69 0.5 ]
#

execute if score #heroes switch.data matches 1 run function switch:prestige/stage/chains/fall_2/1
execute if score #heroes switch.data matches 2 run function switch:prestige/stage/chains/fall_2/2
execute if score #heroes switch.data matches 3 run function switch:prestige/stage/chains/fall_2/3
execute if score #heroes switch.data matches 4 run function switch:prestige/stage/chains/fall_2/4

execute as @e[type=block_display,tag=switch.prestige.chain_2,distance=..8] run data modify entity @s block_state set value "iron_chain"
particle block{block_state:"iron_chain"} ~1.40 ~1.75 ~-1.25 0.2 0.2 0.2 0.2 50 force @a[tag=switch.prestige.seated]
particle electric_spark ~1.40 ~1.75 ~-1.25 0.15 0.15 0.15 1.1 40 force @a[tag=switch.prestige.seated]
particle lava ~1.40 ~1.75 ~-1.25 0.1 0.1 0.1 0 6 force @a[tag=switch.prestige.seated]

