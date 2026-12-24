
#> switch:maps/survival/competitive_palace/regenerate
#
# @within	switch:maps/survival/competitive_palace/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#			switch:competitive/palace/copy
#			switch:competitive/close
#

scoreboard players add #rg_competitive_palace switch.data 1
execute if score #rg_competitive_palace switch.data matches 1 run data modify storage switch:maps to_regenerate.competitive_palace set value 2b
execute if score #rg_competitive_palace switch.data matches 1 in minecraft:overworld run forceload add -64 -2079 -47 -1927
execute if score #rg_competitive_palace switch.data matches 1 in switch:game run forceload add -64 -2079 -47 -1927
execute if score #rg_competitive_palace switch.data matches 1 in minecraft:overworld run forceload add -47 -2079 -29 -1927
execute if score #rg_competitive_palace switch.data matches 1 in switch:game run forceload add -47 -2079 -29 -1927
execute if score #rg_competitive_palace switch.data matches 1 in minecraft:overworld run forceload add -29 -2079 -12 -1927
execute if score #rg_competitive_palace switch.data matches 1 in switch:game run forceload add -29 -2079 -12 -1927
execute if score #rg_competitive_palace switch.data matches 1 in minecraft:overworld run forceload add -12 -2079 6 -1927
execute if score #rg_competitive_palace switch.data matches 1 in switch:game run forceload add -12 -2079 6 -1927
execute if score #rg_competitive_palace switch.data matches 1 in minecraft:overworld run forceload add 6 -2079 23 -1927
execute if score #rg_competitive_palace switch.data matches 1 in switch:game run forceload add 6 -2079 23 -1927
execute if score #rg_competitive_palace switch.data matches 1 in minecraft:overworld run forceload add 23 -2079 40 -1927
execute if score #rg_competitive_palace switch.data matches 1 in switch:game run forceload add 23 -2079 40 -1927
execute if score #rg_competitive_palace switch.data matches 1 in minecraft:overworld run forceload add 40 -2079 58 -1927
execute if score #rg_competitive_palace switch.data matches 1 in switch:game run forceload add 40 -2079 58 -1927
execute if score #rg_competitive_palace switch.data matches 1 in minecraft:overworld run forceload add 58 -2079 75 -1927
execute if score #rg_competitive_palace switch.data matches 1 in switch:game run forceload add 58 -2079 75 -1927
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome -64 64 -2079 -47 79 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome -64 80 -2079 -47 95 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome -64 96 -2079 -47 111 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome -64 112 -2079 -47 127 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome -64 128 -2079 -47 143 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome -47 64 -2079 -29 79 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome -47 80 -2079 -29 95 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome -47 96 -2079 -29 111 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome -47 112 -2079 -29 127 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome -47 128 -2079 -29 143 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome -29 64 -2079 -12 79 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome -29 80 -2079 -12 95 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome -29 96 -2079 -12 111 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome -29 112 -2079 -12 127 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome -29 128 -2079 -12 143 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome -12 64 -2079 6 79 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome -12 80 -2079 6 95 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome -12 96 -2079 6 111 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome -12 112 -2079 6 127 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome -12 128 -2079 6 143 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome 6 64 -2079 23 79 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome 6 80 -2079 23 95 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome 6 96 -2079 23 111 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome 6 112 -2079 23 127 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome 6 128 -2079 23 143 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome 23 64 -2079 40 79 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome 23 80 -2079 40 95 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome 23 96 -2079 40 111 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome 23 112 -2079 40 127 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome 23 128 -2079 40 143 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome 40 64 -2079 58 79 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome 40 80 -2079 58 95 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome 40 96 -2079 58 111 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome 40 112 -2079 58 127 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome 40 128 -2079 58 143 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome 58 64 -2079 75 79 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome 58 80 -2079 75 95 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome 58 96 -2079 75 111 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome 58 112 -2079 75 127 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 640 in switch:game run fillbiome 58 128 -2079 75 143 -1927 switch:competitive

execute if score #rg_competitive_palace switch.data matches 1 run scoreboard players set #rg_competitive_palace_y switch.data 64
execute if score #rg_competitive_palace switch.data matches 1 run scoreboard players set #rg_competitive_palace_mod switch.data 0
execute if score #rg_competitive_palace switch.data matches ..640 summon marker run function switch:maps/survival/competitive_palace/regeneration_on_marker

execute if score #rg_competitive_palace switch.data matches 641.. in switch:game run kill @e[type=item,x=5,y=64,z=-2003,distance=..1000]
execute if score #rg_competitive_palace switch.data matches 641.. run data remove storage switch:maps to_regenerate.competitive_palace

execute if score #rg_competitive_palace switch.data matches 641.. in minecraft:overworld run forceload remove -64 -2079 -47 -1927
execute if score #rg_competitive_palace switch.data matches 641.. in switch:game run forceload remove -64 -2079 -47 -1927
execute if score #rg_competitive_palace switch.data matches 641.. in minecraft:overworld run forceload remove -47 -2079 -29 -1927
execute if score #rg_competitive_palace switch.data matches 641.. in switch:game run forceload remove -47 -2079 -29 -1927
execute if score #rg_competitive_palace switch.data matches 641.. in minecraft:overworld run forceload remove -29 -2079 -12 -1927
execute if score #rg_competitive_palace switch.data matches 641.. in switch:game run forceload remove -29 -2079 -12 -1927
execute if score #rg_competitive_palace switch.data matches 641.. in minecraft:overworld run forceload remove -12 -2079 6 -1927
execute if score #rg_competitive_palace switch.data matches 641.. in switch:game run forceload remove -12 -2079 6 -1927
execute if score #rg_competitive_palace switch.data matches 641.. in minecraft:overworld run forceload remove 6 -2079 23 -1927
execute if score #rg_competitive_palace switch.data matches 641.. in switch:game run forceload remove 6 -2079 23 -1927
execute if score #rg_competitive_palace switch.data matches 641.. in minecraft:overworld run forceload remove 23 -2079 40 -1927
execute if score #rg_competitive_palace switch.data matches 641.. in switch:game run forceload remove 23 -2079 40 -1927
execute if score #rg_competitive_palace switch.data matches 641.. in minecraft:overworld run forceload remove 40 -2079 58 -1927
execute if score #rg_competitive_palace switch.data matches 641.. in switch:game run forceload remove 40 -2079 58 -1927
execute if score #rg_competitive_palace switch.data matches 641.. in minecraft:overworld run forceload remove 58 -2079 75 -1927
execute if score #rg_competitive_palace switch.data matches 641.. in switch:game run forceload remove 58 -2079 75 -1927

execute if score #rg_competitive_palace switch.data matches 641.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Palais de glace","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"32","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_competitive_palace switch.data matches 641.. run function switch:engine/log_message/apply {message:"Map `Palais de glace` just regenerated!"}

execute if score #rg_competitive_palace switch.data matches 641.. run scoreboard players reset #rg_competitive_palace switch.data
execute if score #rg_competitive_palace switch.data matches 1.. run schedule function switch:maps/survival/competitive_palace/regenerate 1t

execute unless score #rg_competitive_palace switch.data matches 1.. if score #state switch.competitive matches 1.. in switch:game run forceload add -16 -2048 15 -1985
execute unless score #rg_competitive_palace switch.data matches 1.. if score #state switch.competitive matches 1.. in switch:game run forceload add 16 -2016 63 -1985
execute unless score #rg_competitive_palace switch.data matches 1.. if score #state switch.competitive matches 1.. in switch:game run forceload add -48 -2016 -17 -1985

