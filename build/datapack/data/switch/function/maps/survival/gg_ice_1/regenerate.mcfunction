
#> switch:maps/survival/gg_ice_1/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/gg_ice_1/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_gg_ice_1 switch.data 1
execute if score #rg_gg_ice_1 switch.data matches 1 run data modify storage switch:maps to_regenerate.gg_ice_1 set value 2b
execute if score #rg_gg_ice_1 switch.data matches 1 in minecraft:overworld run forceload add 10083 8047 10090 8092
execute if score #rg_gg_ice_1 switch.data matches 1 in switch:game run forceload add 10083 8047 10090 8092
execute if score #rg_gg_ice_1 switch.data matches 1 in minecraft:overworld run forceload add 10091 8047 10098 8092
execute if score #rg_gg_ice_1 switch.data matches 1 in switch:game run forceload add 10091 8047 10098 8092
execute if score #rg_gg_ice_1 switch.data matches 1 in minecraft:overworld run forceload add 10099 8047 10106 8092
execute if score #rg_gg_ice_1 switch.data matches 1 in switch:game run forceload add 10099 8047 10106 8092
execute if score #rg_gg_ice_1 switch.data matches 1 in minecraft:overworld run forceload add 10107 8047 10114 8092
execute if score #rg_gg_ice_1 switch.data matches 1 in switch:game run forceload add 10107 8047 10114 8092
execute if score #rg_gg_ice_1 switch.data matches 1 in minecraft:overworld run forceload add 10115 8047 10123 8092
execute if score #rg_gg_ice_1 switch.data matches 1 in switch:game run forceload add 10115 8047 10123 8092

execute if score #rg_gg_ice_1 switch.data matches 1 run scoreboard players set #rg_gg_ice_1_y switch.data 84
execute if score #rg_gg_ice_1 switch.data matches 1 run scoreboard players set #rg_gg_ice_1_mod switch.data 0
execute if score #rg_gg_ice_1 switch.data matches ..265 summon marker run function switch:maps/survival/gg_ice_1/regeneration_on_marker

execute if score #rg_gg_ice_1 switch.data matches 266.. in switch:game run kill @e[type=item,x=10103,y=84,z=8069,distance=..1000]
execute if score #rg_gg_ice_1 switch.data matches 266.. run data remove storage switch:maps to_regenerate.gg_ice_1

execute if score #rg_gg_ice_1 switch.data matches 266.. in minecraft:overworld run forceload remove 10083 8047 10090 8092
execute if score #rg_gg_ice_1 switch.data matches 266.. in switch:game run forceload remove 10083 8047 10090 8092
execute if score #rg_gg_ice_1 switch.data matches 266.. in minecraft:overworld run forceload remove 10091 8047 10098 8092
execute if score #rg_gg_ice_1 switch.data matches 266.. in switch:game run forceload remove 10091 8047 10098 8092
execute if score #rg_gg_ice_1 switch.data matches 266.. in minecraft:overworld run forceload remove 10099 8047 10106 8092
execute if score #rg_gg_ice_1 switch.data matches 266.. in switch:game run forceload remove 10099 8047 10106 8092
execute if score #rg_gg_ice_1 switch.data matches 266.. in minecraft:overworld run forceload remove 10107 8047 10114 8092
execute if score #rg_gg_ice_1 switch.data matches 266.. in switch:game run forceload remove 10107 8047 10114 8092
execute if score #rg_gg_ice_1 switch.data matches 266.. in minecraft:overworld run forceload remove 10115 8047 10123 8092
execute if score #rg_gg_ice_1 switch.data matches 266.. in switch:game run forceload remove 10115 8047 10123 8092

execute if score #rg_gg_ice_1 switch.data matches 266.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Icy Rage","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"13","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_gg_ice_1 switch.data matches 266.. run function switch:engine/log_message/apply {message:"Map `Icy Rage` just regenerated!"}

execute if score #rg_gg_ice_1 switch.data matches 266.. run scoreboard players reset #rg_gg_ice_1 switch.data
execute if score #rg_gg_ice_1 switch.data matches 1.. run schedule function switch:maps/survival/gg_ice_1/regenerate 1t

