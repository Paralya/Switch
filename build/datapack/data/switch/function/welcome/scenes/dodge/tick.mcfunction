
#> switch:welcome/scenes/dodge/tick
#
# @within	switch:welcome/scenes/tick
#

scoreboard players remove #welcome_dodge switch.data 1
execute in minecraft:overworld positioned 10057 -282 2048 run kill @e[tag=switch.welcome.actor,distance=..48]
execute in minecraft:overworld positioned 10057 118 2048 as @e[tag=switch.welcome.actor,distance=..48] at @s run function switch:welcome/scenes/dodge/play
execute if score #welcome_dodge switch.data matches 0 in minecraft:overworld positioned 10057 118 2048 run kill @e[tag=switch.welcome.prop,distance=..48]
execute if score #welcome_dodge switch.data matches 0 in minecraft:overworld positioned 10057 118 2048 run kill @e[tag=switch.welcome.actor,distance=..48]

