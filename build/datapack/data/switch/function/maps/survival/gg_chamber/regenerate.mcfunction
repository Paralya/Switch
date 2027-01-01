
#> switch:maps/survival/gg_chamber/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/gg_chamber/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_gg_chamber switch.data 1
execute if score #rg_gg_chamber switch.data matches 1 run data modify storage switch:maps to_regenerate.gg_chamber set value 2b
execute if score #rg_gg_chamber switch.data matches 1 in minecraft:overworld run forceload add 10042 8094 10049 8138
execute if score #rg_gg_chamber switch.data matches 1 in switch:game run forceload add 10042 8094 10049 8138
execute if score #rg_gg_chamber switch.data matches 1 in minecraft:overworld run forceload add 10050 8094 10057 8138
execute if score #rg_gg_chamber switch.data matches 1 in switch:game run forceload add 10050 8094 10057 8138
execute if score #rg_gg_chamber switch.data matches 1 in minecraft:overworld run forceload add 10058 8094 10064 8138
execute if score #rg_gg_chamber switch.data matches 1 in switch:game run forceload add 10058 8094 10064 8138
execute if score #rg_gg_chamber switch.data matches 1 in minecraft:overworld run forceload add 10065 8094 10072 8138
execute if score #rg_gg_chamber switch.data matches 1 in switch:game run forceload add 10065 8094 10072 8138
execute if score #rg_gg_chamber switch.data matches 1 in minecraft:overworld run forceload add 10073 8094 10081 8138
execute if score #rg_gg_chamber switch.data matches 1 in switch:game run forceload add 10073 8094 10081 8138

execute if score #rg_gg_chamber switch.data matches 1 run scoreboard players set #rg_gg_chamber_y switch.data 84
execute if score #rg_gg_chamber switch.data matches 1 run scoreboard players set #rg_gg_chamber_mod switch.data 0
execute if score #rg_gg_chamber switch.data matches ..265 summon marker run function switch:maps/survival/gg_chamber/regeneration_on_marker

execute if score #rg_gg_chamber switch.data matches 266.. in switch:game run kill @e[type=item,x=10061,y=84,z=8116,distance=..1000]
execute if score #rg_gg_chamber switch.data matches 266.. run data remove storage switch:maps to_regenerate.gg_chamber

execute if score #rg_gg_chamber switch.data matches 266.. in minecraft:overworld run forceload remove 10042 8094 10049 8138
execute if score #rg_gg_chamber switch.data matches 266.. in switch:game run forceload remove 10042 8094 10049 8138
execute if score #rg_gg_chamber switch.data matches 266.. in minecraft:overworld run forceload remove 10050 8094 10057 8138
execute if score #rg_gg_chamber switch.data matches 266.. in switch:game run forceload remove 10050 8094 10057 8138
execute if score #rg_gg_chamber switch.data matches 266.. in minecraft:overworld run forceload remove 10058 8094 10064 8138
execute if score #rg_gg_chamber switch.data matches 266.. in switch:game run forceload remove 10058 8094 10064 8138
execute if score #rg_gg_chamber switch.data matches 266.. in minecraft:overworld run forceload remove 10065 8094 10072 8138
execute if score #rg_gg_chamber switch.data matches 266.. in switch:game run forceload remove 10065 8094 10072 8138
execute if score #rg_gg_chamber switch.data matches 266.. in minecraft:overworld run forceload remove 10073 8094 10081 8138
execute if score #rg_gg_chamber switch.data matches 266.. in switch:game run forceload remove 10073 8094 10081 8138

execute if score #rg_gg_chamber switch.data matches 266.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Chambre de Stoupette","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"13","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_gg_chamber switch.data matches 266.. run function switch:engine/log_message/apply {message:"Map `Chambre de Stoupette` just regenerated!"}

execute if score #rg_gg_chamber switch.data matches 266.. run scoreboard players reset #rg_gg_chamber switch.data
execute if score #rg_gg_chamber switch.data matches 1.. run schedule function switch:maps/survival/gg_chamber/regenerate 1t

