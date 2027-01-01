
#> switch:maps/survival/competitive_palace/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/competitive_palace/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#			switch:competitive/palace/copy
#			switch:competitive/close
#

scoreboard players add #rg_competitive_palace switch.data 1
execute if score #rg_competitive_palace switch.data matches 1 run data modify storage switch:maps to_regenerate.competitive_palace set value 2b
execute if score #rg_competitive_palace switch.data matches 1 in minecraft:overworld run forceload add -64 -2079 -57 -1927
execute if score #rg_competitive_palace switch.data matches 1 in switch:game run forceload add -64 -2079 -57 -1927
execute if score #rg_competitive_palace switch.data matches 1 in minecraft:overworld run forceload add -56 -2079 -49 -1927
execute if score #rg_competitive_palace switch.data matches 1 in switch:game run forceload add -56 -2079 -49 -1927
execute if score #rg_competitive_palace switch.data matches 1 in minecraft:overworld run forceload add -48 -2079 -40 -1927
execute if score #rg_competitive_palace switch.data matches 1 in switch:game run forceload add -48 -2079 -40 -1927
execute if score #rg_competitive_palace switch.data matches 1 in minecraft:overworld run forceload add -39 -2079 -32 -1927
execute if score #rg_competitive_palace switch.data matches 1 in switch:game run forceload add -39 -2079 -32 -1927
execute if score #rg_competitive_palace switch.data matches 1 in minecraft:overworld run forceload add -31 -2079 -24 -1927
execute if score #rg_competitive_palace switch.data matches 1 in switch:game run forceload add -31 -2079 -24 -1927
execute if score #rg_competitive_palace switch.data matches 1 in minecraft:overworld run forceload add -23 -2079 -16 -1927
execute if score #rg_competitive_palace switch.data matches 1 in switch:game run forceload add -23 -2079 -16 -1927
execute if score #rg_competitive_palace switch.data matches 1 in minecraft:overworld run forceload add -15 -2079 -8 -1927
execute if score #rg_competitive_palace switch.data matches 1 in switch:game run forceload add -15 -2079 -8 -1927
execute if score #rg_competitive_palace switch.data matches 1 in minecraft:overworld run forceload add -7 -2079 0 -1927
execute if score #rg_competitive_palace switch.data matches 1 in switch:game run forceload add -7 -2079 0 -1927
execute if score #rg_competitive_palace switch.data matches 1 in minecraft:overworld run forceload add 1 -2079 9 -1927
execute if score #rg_competitive_palace switch.data matches 1 in switch:game run forceload add 1 -2079 9 -1927
execute if score #rg_competitive_palace switch.data matches 1 in minecraft:overworld run forceload add 10 -2079 17 -1927
execute if score #rg_competitive_palace switch.data matches 1 in switch:game run forceload add 10 -2079 17 -1927
execute if score #rg_competitive_palace switch.data matches 1 in minecraft:overworld run forceload add 18 -2079 25 -1927
execute if score #rg_competitive_palace switch.data matches 1 in switch:game run forceload add 18 -2079 25 -1927
execute if score #rg_competitive_palace switch.data matches 1 in minecraft:overworld run forceload add 26 -2079 33 -1927
execute if score #rg_competitive_palace switch.data matches 1 in switch:game run forceload add 26 -2079 33 -1927
execute if score #rg_competitive_palace switch.data matches 1 in minecraft:overworld run forceload add 34 -2079 41 -1927
execute if score #rg_competitive_palace switch.data matches 1 in switch:game run forceload add 34 -2079 41 -1927
execute if score #rg_competitive_palace switch.data matches 1 in minecraft:overworld run forceload add 42 -2079 49 -1927
execute if score #rg_competitive_palace switch.data matches 1 in switch:game run forceload add 42 -2079 49 -1927
execute if score #rg_competitive_palace switch.data matches 1 in minecraft:overworld run forceload add 50 -2079 58 -1927
execute if score #rg_competitive_palace switch.data matches 1 in switch:game run forceload add 50 -2079 58 -1927
execute if score #rg_competitive_palace switch.data matches 1 in minecraft:overworld run forceload add 59 -2079 66 -1927
execute if score #rg_competitive_palace switch.data matches 1 in switch:game run forceload add 59 -2079 66 -1927
execute if score #rg_competitive_palace switch.data matches 1 in minecraft:overworld run forceload add 67 -2079 75 -1927
execute if score #rg_competitive_palace switch.data matches 1 in switch:game run forceload add 67 -2079 75 -1927
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -64 64 -2079 -57 79 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -64 80 -2079 -57 95 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -64 96 -2079 -57 111 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -64 112 -2079 -57 127 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -64 128 -2079 -57 143 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -56 64 -2079 -49 79 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -56 80 -2079 -49 95 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -56 96 -2079 -49 111 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -56 112 -2079 -49 127 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -56 128 -2079 -49 143 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -48 64 -2079 -40 79 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -48 80 -2079 -40 95 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -48 96 -2079 -40 111 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -48 112 -2079 -40 127 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -48 128 -2079 -40 143 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -39 64 -2079 -32 79 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -39 80 -2079 -32 95 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -39 96 -2079 -32 111 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -39 112 -2079 -32 127 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -39 128 -2079 -32 143 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -31 64 -2079 -24 79 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -31 80 -2079 -24 95 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -31 96 -2079 -24 111 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -31 112 -2079 -24 127 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -31 128 -2079 -24 143 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -23 64 -2079 -16 79 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -23 80 -2079 -16 95 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -23 96 -2079 -16 111 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -23 112 -2079 -16 127 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -23 128 -2079 -16 143 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -15 64 -2079 -8 79 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -15 80 -2079 -8 95 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -15 96 -2079 -8 111 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -15 112 -2079 -8 127 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -15 128 -2079 -8 143 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -7 64 -2079 0 79 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -7 80 -2079 0 95 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -7 96 -2079 0 111 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -7 112 -2079 0 127 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome -7 128 -2079 0 143 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 1 64 -2079 9 79 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 1 80 -2079 9 95 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 1 96 -2079 9 111 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 1 112 -2079 9 127 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 1 128 -2079 9 143 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 10 64 -2079 17 79 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 10 80 -2079 17 95 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 10 96 -2079 17 111 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 10 112 -2079 17 127 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 10 128 -2079 17 143 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 18 64 -2079 25 79 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 18 80 -2079 25 95 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 18 96 -2079 25 111 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 18 112 -2079 25 127 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 18 128 -2079 25 143 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 26 64 -2079 33 79 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 26 80 -2079 33 95 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 26 96 -2079 33 111 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 26 112 -2079 33 127 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 26 128 -2079 33 143 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 34 64 -2079 41 79 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 34 80 -2079 41 95 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 34 96 -2079 41 111 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 34 112 -2079 41 127 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 34 128 -2079 41 143 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 42 64 -2079 49 79 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 42 80 -2079 49 95 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 42 96 -2079 49 111 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 42 112 -2079 49 127 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 42 128 -2079 49 143 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 50 64 -2079 58 79 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 50 80 -2079 58 95 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 50 96 -2079 58 111 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 50 112 -2079 58 127 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 50 128 -2079 58 143 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 59 64 -2079 66 79 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 59 80 -2079 66 95 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 59 96 -2079 66 111 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 59 112 -2079 66 127 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 59 128 -2079 66 143 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 67 64 -2079 75 79 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 67 80 -2079 75 95 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 67 96 -2079 75 111 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 67 112 -2079 75 127 -1927 switch:competitive
execute if score #rg_competitive_palace switch.data matches 1360 in switch:game run fillbiome 67 128 -2079 75 143 -1927 switch:competitive

execute if score #rg_competitive_palace switch.data matches 1 run scoreboard players set #rg_competitive_palace_y switch.data 64
execute if score #rg_competitive_palace switch.data matches 1 run scoreboard players set #rg_competitive_palace_mod switch.data 0
execute if score #rg_competitive_palace switch.data matches ..1360 summon marker run function switch:maps/survival/competitive_palace/regeneration_on_marker

execute if score #rg_competitive_palace switch.data matches 1361.. in switch:game run kill @e[type=item,x=5,y=64,z=-2003,distance=..1000]
execute if score #rg_competitive_palace switch.data matches 1361.. run data remove storage switch:maps to_regenerate.competitive_palace

execute if score #rg_competitive_palace switch.data matches 1361.. in minecraft:overworld run forceload remove -64 -2079 -57 -1927
execute if score #rg_competitive_palace switch.data matches 1361.. in switch:game run forceload remove -64 -2079 -57 -1927
execute if score #rg_competitive_palace switch.data matches 1361.. in minecraft:overworld run forceload remove -56 -2079 -49 -1927
execute if score #rg_competitive_palace switch.data matches 1361.. in switch:game run forceload remove -56 -2079 -49 -1927
execute if score #rg_competitive_palace switch.data matches 1361.. in minecraft:overworld run forceload remove -48 -2079 -40 -1927
execute if score #rg_competitive_palace switch.data matches 1361.. in switch:game run forceload remove -48 -2079 -40 -1927
execute if score #rg_competitive_palace switch.data matches 1361.. in minecraft:overworld run forceload remove -39 -2079 -32 -1927
execute if score #rg_competitive_palace switch.data matches 1361.. in switch:game run forceload remove -39 -2079 -32 -1927
execute if score #rg_competitive_palace switch.data matches 1361.. in minecraft:overworld run forceload remove -31 -2079 -24 -1927
execute if score #rg_competitive_palace switch.data matches 1361.. in switch:game run forceload remove -31 -2079 -24 -1927
execute if score #rg_competitive_palace switch.data matches 1361.. in minecraft:overworld run forceload remove -23 -2079 -16 -1927
execute if score #rg_competitive_palace switch.data matches 1361.. in switch:game run forceload remove -23 -2079 -16 -1927
execute if score #rg_competitive_palace switch.data matches 1361.. in minecraft:overworld run forceload remove -15 -2079 -8 -1927
execute if score #rg_competitive_palace switch.data matches 1361.. in switch:game run forceload remove -15 -2079 -8 -1927
execute if score #rg_competitive_palace switch.data matches 1361.. in minecraft:overworld run forceload remove -7 -2079 0 -1927
execute if score #rg_competitive_palace switch.data matches 1361.. in switch:game run forceload remove -7 -2079 0 -1927
execute if score #rg_competitive_palace switch.data matches 1361.. in minecraft:overworld run forceload remove 1 -2079 9 -1927
execute if score #rg_competitive_palace switch.data matches 1361.. in switch:game run forceload remove 1 -2079 9 -1927
execute if score #rg_competitive_palace switch.data matches 1361.. in minecraft:overworld run forceload remove 10 -2079 17 -1927
execute if score #rg_competitive_palace switch.data matches 1361.. in switch:game run forceload remove 10 -2079 17 -1927
execute if score #rg_competitive_palace switch.data matches 1361.. in minecraft:overworld run forceload remove 18 -2079 25 -1927
execute if score #rg_competitive_palace switch.data matches 1361.. in switch:game run forceload remove 18 -2079 25 -1927
execute if score #rg_competitive_palace switch.data matches 1361.. in minecraft:overworld run forceload remove 26 -2079 33 -1927
execute if score #rg_competitive_palace switch.data matches 1361.. in switch:game run forceload remove 26 -2079 33 -1927
execute if score #rg_competitive_palace switch.data matches 1361.. in minecraft:overworld run forceload remove 34 -2079 41 -1927
execute if score #rg_competitive_palace switch.data matches 1361.. in switch:game run forceload remove 34 -2079 41 -1927
execute if score #rg_competitive_palace switch.data matches 1361.. in minecraft:overworld run forceload remove 42 -2079 49 -1927
execute if score #rg_competitive_palace switch.data matches 1361.. in switch:game run forceload remove 42 -2079 49 -1927
execute if score #rg_competitive_palace switch.data matches 1361.. in minecraft:overworld run forceload remove 50 -2079 58 -1927
execute if score #rg_competitive_palace switch.data matches 1361.. in switch:game run forceload remove 50 -2079 58 -1927
execute if score #rg_competitive_palace switch.data matches 1361.. in minecraft:overworld run forceload remove 59 -2079 66 -1927
execute if score #rg_competitive_palace switch.data matches 1361.. in switch:game run forceload remove 59 -2079 66 -1927
execute if score #rg_competitive_palace switch.data matches 1361.. in minecraft:overworld run forceload remove 67 -2079 75 -1927
execute if score #rg_competitive_palace switch.data matches 1361.. in switch:game run forceload remove 67 -2079 75 -1927

execute if score #rg_competitive_palace switch.data matches 1361.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Palais de glace","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"1","color":"#FFA600"},{"text":"m","color":"#FFE60A"},{"text":"08","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_competitive_palace switch.data matches 1361.. run function switch:engine/log_message/apply {message:"Map `Palais de glace` just regenerated!"}

execute if score #rg_competitive_palace switch.data matches 1361.. run scoreboard players reset #rg_competitive_palace switch.data
execute if score #rg_competitive_palace switch.data matches 1.. run schedule function switch:maps/survival/competitive_palace/regenerate 1t

execute unless score #rg_competitive_palace switch.data matches 1.. if score #state switch.competitive matches 1.. in switch:game run forceload add -16 -2048 15 -1985
execute unless score #rg_competitive_palace switch.data matches 1.. if score #state switch.competitive matches 1.. in switch:game run forceload add 16 -2016 63 -1985
execute unless score #rg_competitive_palace switch.data matches 1.. if score #state switch.competitive matches 1.. in switch:game run forceload add -48 -2016 -17 -1985

