
#> switch:prestige/stage/chains/settle_0
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5
#
# @within	switch:prestige/ceremony/step_99 [ in minecraft:overworld & positioned 0.5 69 0.5 ]
#

execute if score #heroes switch.data matches 1 run function switch:prestige/stage/chains/settle_0/1
execute if score #heroes switch.data matches 2 run function switch:prestige/stage/chains/settle_0/2
execute if score #heroes switch.data matches 3 run function switch:prestige/stage/chains/settle_0/3
execute if score #heroes switch.data matches 4 run function switch:prestige/stage/chains/settle_0/4

