
#> switch:welcome/scenes/survive/tick
#
# @within	switch:welcome/scenes/tick
#

scoreboard players remove #welcome_survive switch.data 1
execute in minecraft:overworld positioned 6062 -280 10062 run kill @e[tag=switch.welcome.actor,distance=..48]
execute in minecraft:overworld positioned 6062 120 10062 as @e[tag=switch.welcome.actor,distance=..48] at @s run function switch:welcome/scenes/survive/play
execute if score #welcome_survive switch.data matches 0 in minecraft:overworld positioned 6062 120 10062 run kill @e[tag=switch.welcome.prop,distance=..48]
execute if score #welcome_survive switch.data matches 0 in minecraft:overworld positioned 6062 120 10062 run kill @e[tag=switch.welcome.actor,distance=..48]

