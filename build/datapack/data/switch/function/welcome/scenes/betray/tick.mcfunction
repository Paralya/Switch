
#> switch:welcome/scenes/betray/tick
#
# @within	switch:welcome/scenes/tick
#

scoreboard players remove #welcome_betray switch.data 1
execute in minecraft:overworld positioned 2076 -277 2080 run kill @e[tag=switch.welcome.actor,distance=..48]
execute in minecraft:overworld positioned 2076 123 2080 as @e[tag=switch.welcome.actor,distance=..48] at @s run function switch:welcome/scenes/betray/play
execute if score #welcome_betray switch.data matches 0 in minecraft:overworld positioned 2076 123 2080 run kill @e[tag=switch.welcome.prop,distance=..48]
execute if score #welcome_betray switch.data matches 0 in minecraft:overworld positioned 2076 123 2080 run kill @e[tag=switch.welcome.actor,distance=..48]

