
#> switch:prestige/stage/line_up
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5
#
# @within	switch:prestige/stage/leap
#			switch:prestige/stage/impact
#			switch:prestige/stage/mirror/rise [ positioned ~ ~7 ~ ]
#			switch:prestige/ceremony/step_484 [ in minecraft:overworld & positioned 0.5 69 0.5 & positioned ~ ~20 ~ ]
#

execute if score #heroes switch.data matches 1 positioned ~0 ~ ~ run tp @e[type=mannequin,tag=switch.prestige.body,distance=..48,scores={switch.data=1},limit=1] ~ ~ ~ 180 0
execute if score #heroes switch.data matches 2 positioned ~-0.7 ~ ~ run tp @e[type=mannequin,tag=switch.prestige.body,distance=..48,scores={switch.data=1},limit=1] ~ ~ ~ 180 0
execute if score #heroes switch.data matches 2 positioned ~0.7 ~ ~ run tp @e[type=mannequin,tag=switch.prestige.body,distance=..48,scores={switch.data=2},limit=1] ~ ~ ~ 180 0
execute if score #heroes switch.data matches 3 positioned ~-1.4 ~ ~ run tp @e[type=mannequin,tag=switch.prestige.body,distance=..48,scores={switch.data=1},limit=1] ~ ~ ~ 180 0
execute if score #heroes switch.data matches 3 positioned ~0 ~ ~ run tp @e[type=mannequin,tag=switch.prestige.body,distance=..48,scores={switch.data=2},limit=1] ~ ~ ~ 180 0
execute if score #heroes switch.data matches 3 positioned ~1.4 ~ ~ run tp @e[type=mannequin,tag=switch.prestige.body,distance=..48,scores={switch.data=3},limit=1] ~ ~ ~ 180 0
execute if score #heroes switch.data matches 4 positioned ~-2.1 ~ ~ run tp @e[type=mannequin,tag=switch.prestige.body,distance=..48,scores={switch.data=1},limit=1] ~ ~ ~ 180 0
execute if score #heroes switch.data matches 4 positioned ~-0.7 ~ ~ run tp @e[type=mannequin,tag=switch.prestige.body,distance=..48,scores={switch.data=2},limit=1] ~ ~ ~ 180 0
execute if score #heroes switch.data matches 4 positioned ~0.7 ~ ~ run tp @e[type=mannequin,tag=switch.prestige.body,distance=..48,scores={switch.data=3},limit=1] ~ ~ ~ 180 0
execute if score #heroes switch.data matches 4 positioned ~2.1 ~ ~ run tp @e[type=mannequin,tag=switch.prestige.body,distance=..48,scores={switch.data=4},limit=1] ~ ~ ~ 180 0

