
#> switch:maps/survival/sheepwars_plateforme/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/sheepwars_plateforme/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_sheepwars_plateforme switch.data 1
execute if score #rg_sheepwars_plateforme switch.data matches 1 run data modify storage switch:maps to_regenerate.sheepwars_plateforme set value 2b
execute if score #rg_sheepwars_plateforme switch.data matches 1 in minecraft:overworld run forceload add -10000 0 -9990 75
execute if score #rg_sheepwars_plateforme switch.data matches 1 in switch:game run forceload add -10000 0 -9990 75
execute if score #rg_sheepwars_plateforme switch.data matches 1 in minecraft:overworld run forceload add -9989 0 -9978 75
execute if score #rg_sheepwars_plateforme switch.data matches 1 in switch:game run forceload add -9989 0 -9978 75
execute if score #rg_sheepwars_plateforme switch.data matches 1 in minecraft:overworld run forceload add -9977 0 -9967 75
execute if score #rg_sheepwars_plateforme switch.data matches 1 in switch:game run forceload add -9977 0 -9967 75
execute if score #rg_sheepwars_plateforme switch.data matches 1 in minecraft:overworld run forceload add -9966 0 -9956 75
execute if score #rg_sheepwars_plateforme switch.data matches 1 in switch:game run forceload add -9966 0 -9956 75
execute if score #rg_sheepwars_plateforme switch.data matches 1 in minecraft:overworld run forceload add -9955 0 -9945 75
execute if score #rg_sheepwars_plateforme switch.data matches 1 in switch:game run forceload add -9955 0 -9945 75
execute if score #rg_sheepwars_plateforme switch.data matches 1 in minecraft:overworld run forceload add -9944 0 -9933 75
execute if score #rg_sheepwars_plateforme switch.data matches 1 in switch:game run forceload add -9944 0 -9933 75
execute if score #rg_sheepwars_plateforme switch.data matches 1 in minecraft:overworld run forceload add -9932 0 -9921 75
execute if score #rg_sheepwars_plateforme switch.data matches 1 in switch:game run forceload add -9932 0 -9921 75

execute if score #rg_sheepwars_plateforme switch.data matches 1 run scoreboard players set #rg_sheepwars_plateforme_y switch.data 100
execute if score #rg_sheepwars_plateforme switch.data matches 1 run scoreboard players set #rg_sheepwars_plateforme_mod switch.data 0
execute if score #rg_sheepwars_plateforme switch.data matches ..490 summon marker run function switch:maps/survival/sheepwars_plateforme/regeneration_on_marker

execute if score #rg_sheepwars_plateforme switch.data matches 491.. in switch:game run kill @e[type=item,x=-9960,y=100,z=37,distance=..1000]
execute if score #rg_sheepwars_plateforme switch.data matches 491.. run data remove storage switch:maps to_regenerate.sheepwars_plateforme

execute if score #rg_sheepwars_plateforme switch.data matches 491.. in minecraft:overworld run forceload remove -10000 0 -9990 75
execute if score #rg_sheepwars_plateforme switch.data matches 491.. in switch:game run forceload remove -10000 0 -9990 75
execute if score #rg_sheepwars_plateforme switch.data matches 491.. in minecraft:overworld run forceload remove -9989 0 -9978 75
execute if score #rg_sheepwars_plateforme switch.data matches 491.. in switch:game run forceload remove -9989 0 -9978 75
execute if score #rg_sheepwars_plateforme switch.data matches 491.. in minecraft:overworld run forceload remove -9977 0 -9967 75
execute if score #rg_sheepwars_plateforme switch.data matches 491.. in switch:game run forceload remove -9977 0 -9967 75
execute if score #rg_sheepwars_plateforme switch.data matches 491.. in minecraft:overworld run forceload remove -9966 0 -9956 75
execute if score #rg_sheepwars_plateforme switch.data matches 491.. in switch:game run forceload remove -9966 0 -9956 75
execute if score #rg_sheepwars_plateforme switch.data matches 491.. in minecraft:overworld run forceload remove -9955 0 -9945 75
execute if score #rg_sheepwars_plateforme switch.data matches 491.. in switch:game run forceload remove -9955 0 -9945 75
execute if score #rg_sheepwars_plateforme switch.data matches 491.. in minecraft:overworld run forceload remove -9944 0 -9933 75
execute if score #rg_sheepwars_plateforme switch.data matches 491.. in switch:game run forceload remove -9944 0 -9933 75
execute if score #rg_sheepwars_plateforme switch.data matches 491.. in minecraft:overworld run forceload remove -9932 0 -9921 75
execute if score #rg_sheepwars_plateforme switch.data matches 491.. in switch:game run forceload remove -9932 0 -9921 75

execute if score #rg_sheepwars_plateforme switch.data matches 491.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Sheepwars Plateforme","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"24","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_sheepwars_plateforme switch.data matches 491.. run function switch:engine/log_message/apply {message:"Map `Sheepwars Plateforme` just regenerated!"}

execute if score #rg_sheepwars_plateforme switch.data matches 491.. run scoreboard players reset #rg_sheepwars_plateforme switch.data
execute if score #rg_sheepwars_plateforme switch.data matches 1.. run schedule function switch:maps/survival/sheepwars_plateforme/regenerate 1t

