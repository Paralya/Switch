
#> switch:prestige/stage/constellation/sit
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5
#
# @within	switch:prestige/ceremony/step_48 [ in minecraft:overworld & positioned 0.5 69 0.5 ]
#

execute if score #heroes switch.data matches 1 positioned ~0 ~ ~ run function switch:prestige/stage/constellation/sit_down {slot:1,height:3.5}
execute if score #heroes switch.data matches 2 positioned ~-0.7 ~ ~ run function switch:prestige/stage/constellation/sit_down {slot:1,height:4}
execute if score #heroes switch.data matches 2 positioned ~0.7 ~ ~ run function switch:prestige/stage/constellation/sit_down {slot:2,height:4}
execute if score #heroes switch.data matches 3 positioned ~-1.4 ~ ~ run function switch:prestige/stage/constellation/sit_down {slot:1,height:4}
execute if score #heroes switch.data matches 3 positioned ~0 ~ ~ run function switch:prestige/stage/constellation/sit_down {slot:2,height:3.5}
execute if score #heroes switch.data matches 3 positioned ~1.4 ~ ~ run function switch:prestige/stage/constellation/sit_down {slot:3,height:4}
execute if score #heroes switch.data matches 4 positioned ~-2.1 ~ ~ run function switch:prestige/stage/constellation/sit_down {slot:1,height:4}
execute if score #heroes switch.data matches 4 positioned ~-0.7 ~ ~ run function switch:prestige/stage/constellation/sit_down {slot:2,height:4}
execute if score #heroes switch.data matches 4 positioned ~0.7 ~ ~ run function switch:prestige/stage/constellation/sit_down {slot:3,height:4}
execute if score #heroes switch.data matches 4 positioned ~2.1 ~ ~ run function switch:prestige/stage/constellation/sit_down {slot:4,height:4}
execute as @e[type=mannequin,tag=switch.prestige.body,distance=..48] at @s run rotate @s 0 -18

