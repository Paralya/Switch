
#> switch:maps/survival/gg_grass_3/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/gg_grass_3/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_gg_grass_3 switch.data 1
execute if score #rg_gg_grass_3 switch.data matches 1 run data modify storage switch:maps to_regenerate.gg_grass_3 set value 2b
execute if score #rg_gg_grass_3 switch.data matches 1 in minecraft:overworld run forceload add 10124 8093 10131 8138
execute if score #rg_gg_grass_3 switch.data matches 1 in switch:game run forceload add 10124 8093 10131 8138
execute if score #rg_gg_grass_3 switch.data matches 1 in minecraft:overworld run forceload add 10132 8093 10139 8138
execute if score #rg_gg_grass_3 switch.data matches 1 in switch:game run forceload add 10132 8093 10139 8138
execute if score #rg_gg_grass_3 switch.data matches 1 in minecraft:overworld run forceload add 10140 8093 10147 8138
execute if score #rg_gg_grass_3 switch.data matches 1 in switch:game run forceload add 10140 8093 10147 8138
execute if score #rg_gg_grass_3 switch.data matches 1 in minecraft:overworld run forceload add 10148 8093 10155 8138
execute if score #rg_gg_grass_3 switch.data matches 1 in switch:game run forceload add 10148 8093 10155 8138
execute if score #rg_gg_grass_3 switch.data matches 1 in minecraft:overworld run forceload add 10156 8093 10164 8138
execute if score #rg_gg_grass_3 switch.data matches 1 in switch:game run forceload add 10156 8093 10164 8138

execute if score #rg_gg_grass_3 switch.data matches 1 run scoreboard players set #rg_gg_grass_3_y switch.data 84
execute if score #rg_gg_grass_3 switch.data matches 1 run scoreboard players set #rg_gg_grass_3_mod switch.data 0
execute if score #rg_gg_grass_3 switch.data matches ..265 summon marker run function switch:maps/survival/gg_grass_3/regeneration_on_marker

execute if score #rg_gg_grass_3 switch.data matches 266.. in switch:game run kill @e[type=item,x=10144,y=84,z=8115,distance=..1000]
execute if score #rg_gg_grass_3 switch.data matches 266.. run data remove storage switch:maps to_regenerate.gg_grass_3

execute if score #rg_gg_grass_3 switch.data matches 266.. in minecraft:overworld run forceload remove 10124 8093 10131 8138
execute if score #rg_gg_grass_3 switch.data matches 266.. in switch:game run forceload remove 10124 8093 10131 8138
execute if score #rg_gg_grass_3 switch.data matches 266.. in minecraft:overworld run forceload remove 10132 8093 10139 8138
execute if score #rg_gg_grass_3 switch.data matches 266.. in switch:game run forceload remove 10132 8093 10139 8138
execute if score #rg_gg_grass_3 switch.data matches 266.. in minecraft:overworld run forceload remove 10140 8093 10147 8138
execute if score #rg_gg_grass_3 switch.data matches 266.. in switch:game run forceload remove 10140 8093 10147 8138
execute if score #rg_gg_grass_3 switch.data matches 266.. in minecraft:overworld run forceload remove 10148 8093 10155 8138
execute if score #rg_gg_grass_3 switch.data matches 266.. in switch:game run forceload remove 10148 8093 10155 8138
execute if score #rg_gg_grass_3 switch.data matches 266.. in minecraft:overworld run forceload remove 10156 8093 10164 8138
execute if score #rg_gg_grass_3 switch.data matches 266.. in switch:game run forceload remove 10156 8093 10164 8138

execute if score #rg_gg_grass_3 switch.data matches 266.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Cavy Grass","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"13","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_gg_grass_3 switch.data matches 266.. run function switch:engine/log_message/apply {message:"Map `Cavy Grass` just regenerated!"}

execute if score #rg_gg_grass_3 switch.data matches 266.. run scoreboard players reset #rg_gg_grass_3 switch.data
execute if score #rg_gg_grass_3 switch.data matches 1.. run schedule function switch:maps/survival/gg_grass_3/regenerate 1t

