
#> switch:maps/survival/area_51/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/area_51/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_area_51 switch.data 1
execute if score #rg_area_51 switch.data matches 1 run data modify storage switch:maps to_regenerate.area_51 set value 2b
execute if score #rg_area_51 switch.data matches 1 in minecraft:overworld run forceload add 0 2000 8 2126
execute if score #rg_area_51 switch.data matches 1 in switch:game run forceload add 0 2000 8 2126
execute if score #rg_area_51 switch.data matches 1 in minecraft:overworld run forceload add 9 2000 17 2126
execute if score #rg_area_51 switch.data matches 1 in switch:game run forceload add 9 2000 17 2126
execute if score #rg_area_51 switch.data matches 1 in minecraft:overworld run forceload add 18 2000 26 2126
execute if score #rg_area_51 switch.data matches 1 in switch:game run forceload add 18 2000 26 2126
execute if score #rg_area_51 switch.data matches 1 in minecraft:overworld run forceload add 27 2000 35 2126
execute if score #rg_area_51 switch.data matches 1 in switch:game run forceload add 27 2000 35 2126
execute if score #rg_area_51 switch.data matches 1 in minecraft:overworld run forceload add 36 2000 44 2126
execute if score #rg_area_51 switch.data matches 1 in switch:game run forceload add 36 2000 44 2126
execute if score #rg_area_51 switch.data matches 1 in minecraft:overworld run forceload add 45 2000 53 2126
execute if score #rg_area_51 switch.data matches 1 in switch:game run forceload add 45 2000 53 2126
execute if score #rg_area_51 switch.data matches 1 in minecraft:overworld run forceload add 54 2000 62 2126
execute if score #rg_area_51 switch.data matches 1 in switch:game run forceload add 54 2000 62 2126
execute if score #rg_area_51 switch.data matches 1 in minecraft:overworld run forceload add 63 2000 71 2126
execute if score #rg_area_51 switch.data matches 1 in switch:game run forceload add 63 2000 71 2126
execute if score #rg_area_51 switch.data matches 1 in minecraft:overworld run forceload add 72 2000 80 2126
execute if score #rg_area_51 switch.data matches 1 in switch:game run forceload add 72 2000 80 2126
execute if score #rg_area_51 switch.data matches 1 in minecraft:overworld run forceload add 81 2000 89 2126
execute if score #rg_area_51 switch.data matches 1 in switch:game run forceload add 81 2000 89 2126
execute if score #rg_area_51 switch.data matches 1 in minecraft:overworld run forceload add 90 2000 98 2126
execute if score #rg_area_51 switch.data matches 1 in switch:game run forceload add 90 2000 98 2126
execute if score #rg_area_51 switch.data matches 1 in minecraft:overworld run forceload add 99 2000 108 2126
execute if score #rg_area_51 switch.data matches 1 in switch:game run forceload add 99 2000 108 2126

execute if score #rg_area_51 switch.data matches 1 run scoreboard players set #rg_area_51_y switch.data 100
execute if score #rg_area_51 switch.data matches 1 run scoreboard players set #rg_area_51_mod switch.data 0
execute if score #rg_area_51 switch.data matches ..1128 summon marker run function switch:maps/survival/area_51/regeneration_on_marker

execute if score #rg_area_51 switch.data matches 1129.. in switch:game run kill @e[type=item,x=54,y=100,z=2063,distance=..1000]
execute if score #rg_area_51 switch.data matches 1129.. run data remove storage switch:maps to_regenerate.area_51

execute if score #rg_area_51 switch.data matches 1129.. in minecraft:overworld run forceload remove 0 2000 8 2126
execute if score #rg_area_51 switch.data matches 1129.. in switch:game run forceload remove 0 2000 8 2126
execute if score #rg_area_51 switch.data matches 1129.. in minecraft:overworld run forceload remove 9 2000 17 2126
execute if score #rg_area_51 switch.data matches 1129.. in switch:game run forceload remove 9 2000 17 2126
execute if score #rg_area_51 switch.data matches 1129.. in minecraft:overworld run forceload remove 18 2000 26 2126
execute if score #rg_area_51 switch.data matches 1129.. in switch:game run forceload remove 18 2000 26 2126
execute if score #rg_area_51 switch.data matches 1129.. in minecraft:overworld run forceload remove 27 2000 35 2126
execute if score #rg_area_51 switch.data matches 1129.. in switch:game run forceload remove 27 2000 35 2126
execute if score #rg_area_51 switch.data matches 1129.. in minecraft:overworld run forceload remove 36 2000 44 2126
execute if score #rg_area_51 switch.data matches 1129.. in switch:game run forceload remove 36 2000 44 2126
execute if score #rg_area_51 switch.data matches 1129.. in minecraft:overworld run forceload remove 45 2000 53 2126
execute if score #rg_area_51 switch.data matches 1129.. in switch:game run forceload remove 45 2000 53 2126
execute if score #rg_area_51 switch.data matches 1129.. in minecraft:overworld run forceload remove 54 2000 62 2126
execute if score #rg_area_51 switch.data matches 1129.. in switch:game run forceload remove 54 2000 62 2126
execute if score #rg_area_51 switch.data matches 1129.. in minecraft:overworld run forceload remove 63 2000 71 2126
execute if score #rg_area_51 switch.data matches 1129.. in switch:game run forceload remove 63 2000 71 2126
execute if score #rg_area_51 switch.data matches 1129.. in minecraft:overworld run forceload remove 72 2000 80 2126
execute if score #rg_area_51 switch.data matches 1129.. in switch:game run forceload remove 72 2000 80 2126
execute if score #rg_area_51 switch.data matches 1129.. in minecraft:overworld run forceload remove 81 2000 89 2126
execute if score #rg_area_51 switch.data matches 1129.. in switch:game run forceload remove 81 2000 89 2126
execute if score #rg_area_51 switch.data matches 1129.. in minecraft:overworld run forceload remove 90 2000 98 2126
execute if score #rg_area_51 switch.data matches 1129.. in switch:game run forceload remove 90 2000 98 2126
execute if score #rg_area_51 switch.data matches 1129.. in minecraft:overworld run forceload remove 99 2000 108 2126
execute if score #rg_area_51 switch.data matches 1129.. in switch:game run forceload remove 99 2000 108 2126

execute if score #rg_area_51 switch.data matches 1129.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Area 51","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"56","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_area_51 switch.data matches 1129.. run function switch:engine/log_message/apply {message:"Map `Area 51` just regenerated!"}

execute if score #rg_area_51 switch.data matches 1129.. run scoreboard players reset #rg_area_51 switch.data
execute if score #rg_area_51 switch.data matches 1.. run schedule function switch:maps/survival/area_51/regenerate 1t

