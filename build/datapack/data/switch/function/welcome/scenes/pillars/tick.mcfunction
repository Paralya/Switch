
#> switch:welcome/scenes/pillars/tick
#
# @within	switch:welcome/scenes/tick
#

scoreboard players remove #welcome_pillars switch.data 1
execute in minecraft:overworld positioned 10050 -274 -11950 run kill @e[tag=switch.welcome.actor,distance=..48]
execute in minecraft:overworld positioned 10050 126 -11950 as @e[tag=switch.welcome.actor,distance=..48] at @s run function switch:welcome/scenes/pillars/play
execute if score #welcome_pillars switch.data matches 0 in minecraft:overworld positioned 10050 126 -11950 run kill @e[tag=switch.welcome.prop,distance=..48]
execute if score #welcome_pillars switch.data matches 0 in minecraft:overworld positioned 10050 126 -11950 run kill @e[tag=switch.welcome.actor,distance=..48]

