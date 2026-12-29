
#> switch:prestige/stage/chains/settle_1
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5
#
# @within	switch:prestige/ceremony/step_163 [ in minecraft:overworld & positioned 0.5 69 0.5 ]
#

execute if score #heroes switch.data matches 1 run function switch:prestige/stage/chains/settle_1/1
execute if score #heroes switch.data matches 2 run function switch:prestige/stage/chains/settle_1/2
execute if score #heroes switch.data matches 3 run function switch:prestige/stage/chains/settle_1/3
execute if score #heroes switch.data matches 4 run function switch:prestige/stage/chains/settle_1/4

