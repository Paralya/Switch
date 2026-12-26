
#> switch:welcome/scenes/dig/tick
#
# @within	switch:welcome/scenes/tick
#

scoreboard players remove #welcome_dig switch.data 1
execute in minecraft:overworld positioned 2042 -322 -5946 run kill @e[tag=switch.welcome.actor,distance=..48]
execute in minecraft:overworld positioned 2042 78 -5946 as @e[tag=switch.welcome.actor,distance=..48] at @s run function switch:welcome/scenes/dig/play
execute if score #welcome_dig switch.data matches 0 in minecraft:overworld positioned 2042 78 -5946 run kill @e[tag=switch.welcome.prop,distance=..48]
execute if score #welcome_dig switch.data matches 0 in minecraft:overworld positioned 2042 78 -5946 run kill @e[tag=switch.welcome.actor,distance=..48]

