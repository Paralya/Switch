
#> switch:maps/survival/sheepwars_bonbons/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/sheepwars_bonbons/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_sheepwars_bonbons switch.data 1
execute if score #rg_sheepwars_bonbons switch.data matches 1 run data modify storage switch:maps to_regenerate.sheepwars_bonbons set value 2b
execute if score #rg_sheepwars_bonbons switch.data matches 1 in minecraft:overworld run forceload add -10000 2000 -9992 2114
execute if score #rg_sheepwars_bonbons switch.data matches 1 in switch:game run forceload add -10000 2000 -9992 2114
execute if score #rg_sheepwars_bonbons switch.data matches 1 in minecraft:overworld run forceload add -9991 2000 -9983 2114
execute if score #rg_sheepwars_bonbons switch.data matches 1 in switch:game run forceload add -9991 2000 -9983 2114
execute if score #rg_sheepwars_bonbons switch.data matches 1 in minecraft:overworld run forceload add -9982 2000 -9973 2114
execute if score #rg_sheepwars_bonbons switch.data matches 1 in switch:game run forceload add -9982 2000 -9973 2114
execute if score #rg_sheepwars_bonbons switch.data matches 1 in minecraft:overworld run forceload add -9972 2000 -9964 2114
execute if score #rg_sheepwars_bonbons switch.data matches 1 in switch:game run forceload add -9972 2000 -9964 2114
execute if score #rg_sheepwars_bonbons switch.data matches 1 in minecraft:overworld run forceload add -9963 2000 -9955 2114
execute if score #rg_sheepwars_bonbons switch.data matches 1 in switch:game run forceload add -9963 2000 -9955 2114
execute if score #rg_sheepwars_bonbons switch.data matches 1 in minecraft:overworld run forceload add -9954 2000 -9946 2114
execute if score #rg_sheepwars_bonbons switch.data matches 1 in switch:game run forceload add -9954 2000 -9946 2114
execute if score #rg_sheepwars_bonbons switch.data matches 1 in minecraft:overworld run forceload add -9945 2000 -9936 2114
execute if score #rg_sheepwars_bonbons switch.data matches 1 in switch:game run forceload add -9945 2000 -9936 2114
execute if score #rg_sheepwars_bonbons switch.data matches 1 in minecraft:overworld run forceload add -9935 2000 -9927 2114
execute if score #rg_sheepwars_bonbons switch.data matches 1 in switch:game run forceload add -9935 2000 -9927 2114
execute if score #rg_sheepwars_bonbons switch.data matches 1 in minecraft:overworld run forceload add -9926 2000 -9917 2114
execute if score #rg_sheepwars_bonbons switch.data matches 1 in switch:game run forceload add -9926 2000 -9917 2114

execute if score #rg_sheepwars_bonbons switch.data matches 1 run scoreboard players set #rg_sheepwars_bonbons_y switch.data 100
execute if score #rg_sheepwars_bonbons switch.data matches 1 run scoreboard players set #rg_sheepwars_bonbons_mod switch.data 0
execute if score #rg_sheepwars_bonbons switch.data matches ..756 summon marker run function switch:maps/survival/sheepwars_bonbons/regeneration_on_marker

execute if score #rg_sheepwars_bonbons switch.data matches 757.. in switch:game run kill @e[type=item,x=-9958,y=100,z=2057,distance=..1000]
execute if score #rg_sheepwars_bonbons switch.data matches 757.. run data remove storage switch:maps to_regenerate.sheepwars_bonbons

execute if score #rg_sheepwars_bonbons switch.data matches 757.. in minecraft:overworld run forceload remove -10000 2000 -9992 2114
execute if score #rg_sheepwars_bonbons switch.data matches 757.. in switch:game run forceload remove -10000 2000 -9992 2114
execute if score #rg_sheepwars_bonbons switch.data matches 757.. in minecraft:overworld run forceload remove -9991 2000 -9983 2114
execute if score #rg_sheepwars_bonbons switch.data matches 757.. in switch:game run forceload remove -9991 2000 -9983 2114
execute if score #rg_sheepwars_bonbons switch.data matches 757.. in minecraft:overworld run forceload remove -9982 2000 -9973 2114
execute if score #rg_sheepwars_bonbons switch.data matches 757.. in switch:game run forceload remove -9982 2000 -9973 2114
execute if score #rg_sheepwars_bonbons switch.data matches 757.. in minecraft:overworld run forceload remove -9972 2000 -9964 2114
execute if score #rg_sheepwars_bonbons switch.data matches 757.. in switch:game run forceload remove -9972 2000 -9964 2114
execute if score #rg_sheepwars_bonbons switch.data matches 757.. in minecraft:overworld run forceload remove -9963 2000 -9955 2114
execute if score #rg_sheepwars_bonbons switch.data matches 757.. in switch:game run forceload remove -9963 2000 -9955 2114
execute if score #rg_sheepwars_bonbons switch.data matches 757.. in minecraft:overworld run forceload remove -9954 2000 -9946 2114
execute if score #rg_sheepwars_bonbons switch.data matches 757.. in switch:game run forceload remove -9954 2000 -9946 2114
execute if score #rg_sheepwars_bonbons switch.data matches 757.. in minecraft:overworld run forceload remove -9945 2000 -9936 2114
execute if score #rg_sheepwars_bonbons switch.data matches 757.. in switch:game run forceload remove -9945 2000 -9936 2114
execute if score #rg_sheepwars_bonbons switch.data matches 757.. in minecraft:overworld run forceload remove -9935 2000 -9927 2114
execute if score #rg_sheepwars_bonbons switch.data matches 757.. in switch:game run forceload remove -9935 2000 -9927 2114
execute if score #rg_sheepwars_bonbons switch.data matches 757.. in minecraft:overworld run forceload remove -9926 2000 -9917 2114
execute if score #rg_sheepwars_bonbons switch.data matches 757.. in switch:game run forceload remove -9926 2000 -9917 2114

execute if score #rg_sheepwars_bonbons switch.data matches 757.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Sheepwars Bonbons","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"37","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_sheepwars_bonbons switch.data matches 757.. run function switch:engine/log_message/apply {message:"Map `Sheepwars Bonbons` just regenerated!"}

execute if score #rg_sheepwars_bonbons switch.data matches 757.. run scoreboard players reset #rg_sheepwars_bonbons switch.data
execute if score #rg_sheepwars_bonbons switch.data matches 1.. run schedule function switch:maps/survival/sheepwars_bonbons/regenerate 1t

