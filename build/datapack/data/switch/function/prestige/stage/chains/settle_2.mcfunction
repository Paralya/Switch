
#> switch:prestige/stage/chains/settle_2
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5
#
# @within	switch:prestige/ceremony/step_228 [ in minecraft:overworld & positioned 0.5 69 0.5 ]
#

execute if score #heroes switch.data matches 1 run function switch:prestige/stage/chains/settle_2/1
execute if score #heroes switch.data matches 2 run function switch:prestige/stage/chains/settle_2/2
execute if score #heroes switch.data matches 3 run function switch:prestige/stage/chains/settle_2/3
execute if score #heroes switch.data matches 4 run function switch:prestige/stage/chains/settle_2/4

