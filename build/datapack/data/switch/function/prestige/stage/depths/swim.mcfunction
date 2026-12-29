
#> switch:prestige/stage/depths/swim
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5
#
# @within	switch:prestige/ceremony/step_355 [ in minecraft:overworld & positioned 0.5 69 0.5 ]
#

execute as @e[type=mannequin,tag=switch.prestige.body,distance=..48] run data merge entity @s {pose:"swimming"}
execute if score #heroes switch.data matches 1 run tp @e[type=mannequin,tag=switch.prestige.body,distance=..48,scores={switch.data=1},limit=1] ~5.796 ~7 ~1.553 15 -34
execute if score #heroes switch.data matches 2 run tp @e[type=mannequin,tag=switch.prestige.body,distance=..48,scores={switch.data=1},limit=1] ~5.967 ~7 ~0.627 6 -34
execute if score #heroes switch.data matches 2 run tp @e[type=mannequin,tag=switch.prestige.body,distance=..48,scores={switch.data=2},limit=1] ~5.481 ~7 ~2.440 24 -34
execute if score #heroes switch.data matches 3 run tp @e[type=mannequin,tag=switch.prestige.body,distance=..48,scores={switch.data=1},limit=1] ~5.992 ~7 ~-0.314 -3 -34
execute if score #heroes switch.data matches 3 run tp @e[type=mannequin,tag=switch.prestige.body,distance=..48,scores={switch.data=2},limit=1] ~5.796 ~7 ~1.553 15 -34
execute if score #heroes switch.data matches 3 run tp @e[type=mannequin,tag=switch.prestige.body,distance=..48,scores={switch.data=3},limit=1] ~5.032 ~7 ~3.268 33 -34
execute if score #heroes switch.data matches 4 run tp @e[type=mannequin,tag=switch.prestige.body,distance=..48,scores={switch.data=1},limit=1] ~5.869 ~7 ~-1.247 -12 -34
execute if score #heroes switch.data matches 4 run tp @e[type=mannequin,tag=switch.prestige.body,distance=..48,scores={switch.data=2},limit=1] ~5.967 ~7 ~0.627 6 -34
execute if score #heroes switch.data matches 4 run tp @e[type=mannequin,tag=switch.prestige.body,distance=..48,scores={switch.data=3},limit=1] ~5.481 ~7 ~2.440 24 -34
execute if score #heroes switch.data matches 4 run tp @e[type=mannequin,tag=switch.prestige.body,distance=..48,scores={switch.data=4},limit=1] ~4.459 ~7 ~4.015 42 -34

