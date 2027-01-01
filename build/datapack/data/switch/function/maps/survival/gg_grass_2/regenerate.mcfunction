
#> switch:maps/survival/gg_grass_2/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/gg_grass_2/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_gg_grass_2 switch.data 1
execute if score #rg_gg_grass_2 switch.data matches 1 run data modify storage switch:maps to_regenerate.gg_grass_2 set value 2b
execute if score #rg_gg_grass_2 switch.data matches 1 in minecraft:overworld run forceload add 10001 8001 10008 8046
execute if score #rg_gg_grass_2 switch.data matches 1 in switch:game run forceload add 10001 8001 10008 8046
execute if score #rg_gg_grass_2 switch.data matches 1 in minecraft:overworld run forceload add 10009 8001 10016 8046
execute if score #rg_gg_grass_2 switch.data matches 1 in switch:game run forceload add 10009 8001 10016 8046
execute if score #rg_gg_grass_2 switch.data matches 1 in minecraft:overworld run forceload add 10017 8001 10024 8046
execute if score #rg_gg_grass_2 switch.data matches 1 in switch:game run forceload add 10017 8001 10024 8046
execute if score #rg_gg_grass_2 switch.data matches 1 in minecraft:overworld run forceload add 10025 8001 10032 8046
execute if score #rg_gg_grass_2 switch.data matches 1 in switch:game run forceload add 10025 8001 10032 8046
execute if score #rg_gg_grass_2 switch.data matches 1 in minecraft:overworld run forceload add 10033 8001 10041 8046
execute if score #rg_gg_grass_2 switch.data matches 1 in switch:game run forceload add 10033 8001 10041 8046

execute if score #rg_gg_grass_2 switch.data matches 1 run scoreboard players set #rg_gg_grass_2_y switch.data 84
execute if score #rg_gg_grass_2 switch.data matches 1 run scoreboard players set #rg_gg_grass_2_mod switch.data 0
execute if score #rg_gg_grass_2 switch.data matches ..265 summon marker run function switch:maps/survival/gg_grass_2/regeneration_on_marker

execute if score #rg_gg_grass_2 switch.data matches 266.. in switch:game run kill @e[type=item,x=10021,y=84,z=8023,distance=..1000]
execute if score #rg_gg_grass_2 switch.data matches 266.. run data remove storage switch:maps to_regenerate.gg_grass_2

execute if score #rg_gg_grass_2 switch.data matches 266.. in minecraft:overworld run forceload remove 10001 8001 10008 8046
execute if score #rg_gg_grass_2 switch.data matches 266.. in switch:game run forceload remove 10001 8001 10008 8046
execute if score #rg_gg_grass_2 switch.data matches 266.. in minecraft:overworld run forceload remove 10009 8001 10016 8046
execute if score #rg_gg_grass_2 switch.data matches 266.. in switch:game run forceload remove 10009 8001 10016 8046
execute if score #rg_gg_grass_2 switch.data matches 266.. in minecraft:overworld run forceload remove 10017 8001 10024 8046
execute if score #rg_gg_grass_2 switch.data matches 266.. in switch:game run forceload remove 10017 8001 10024 8046
execute if score #rg_gg_grass_2 switch.data matches 266.. in minecraft:overworld run forceload remove 10025 8001 10032 8046
execute if score #rg_gg_grass_2 switch.data matches 266.. in switch:game run forceload remove 10025 8001 10032 8046
execute if score #rg_gg_grass_2 switch.data matches 266.. in minecraft:overworld run forceload remove 10033 8001 10041 8046
execute if score #rg_gg_grass_2 switch.data matches 266.. in switch:game run forceload remove 10033 8001 10041 8046

execute if score #rg_gg_grass_2 switch.data matches 266.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Bridgy Grass","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"13","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_gg_grass_2 switch.data matches 266.. run function switch:engine/log_message/apply {message:"Map `Bridgy Grass` just regenerated!"}

execute if score #rg_gg_grass_2 switch.data matches 266.. run scoreboard players reset #rg_gg_grass_2 switch.data
execute if score #rg_gg_grass_2 switch.data matches 1.. run schedule function switch:maps/survival/gg_grass_2/regenerate 1t

