
#> switch:welcome/scenes/shoot/tick
#
# @within	switch:welcome/scenes/tick
#

scoreboard players remove #welcome_shoot switch.data 1
execute in minecraft:overworld positioned 10036 -270 -9966 run kill @e[tag=switch.welcome.actor,distance=..48]
execute in minecraft:overworld positioned 10036 130 -9966 as @e[tag=switch.welcome.actor,distance=..48] at @s run function switch:welcome/scenes/shoot/play
execute if score #welcome_shoot switch.data matches 0 in minecraft:overworld positioned 10036 130 -9966 run kill @e[tag=switch.welcome.prop,distance=..48]
execute if score #welcome_shoot switch.data matches 0 in minecraft:overworld positioned 10036 130 -9966 run kill @e[tag=switch.welcome.actor,distance=..48]

