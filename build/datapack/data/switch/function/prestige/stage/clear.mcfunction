
#> switch:prestige/stage/clear
#
# @executed	in minecraft:overworld & positioned 0.5 69 0.5
#
# @within	switch:prestige/stage/prepare
#			switch:prestige/ceremony/step_114 [ in minecraft:overworld & positioned 0.5 69 0.5 ]
#			switch:prestige/ceremony/clean [ in minecraft:overworld & positioned 0.5 69 0.5 ]
#

execute as @e[type=mannequin,tag=switch.prestige.stage,distance=..100] at @s run tp @s ~ ~-500 ~
kill @e[tag=switch.prestige.stage]
fill ~0 ~6 ~ ~0 ~22 ~ air replace light
fill ~-10 ~6 ~ ~-10 ~22 ~ air replace light
fill ~-5 ~6 ~ ~-5 ~22 ~ air replace light
fill ~5 ~6 ~ ~5 ~22 ~ air replace light
fill ~10 ~6 ~ ~10 ~22 ~ air replace light
data modify storage switch:prestige stage set value {spin:3}
scoreboard players set #lift_left switch.data 0
scoreboard players set #lift_speed switch.data 0

