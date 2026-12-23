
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
execute if score #rg_competitive_palace switch.data matches 1 in minecraft:overworld run forceload add -63 -2078 -46 -1928
execute if score #rg_competitive_palace switch.data matches 1 in switch:game run forceload add -63 -2078 -46 -1928
execute if score #rg_competitive_palace switch.data matches 1 in minecraft:overworld run forceload add -46 -2078 -29 -1928
execute if score #rg_competitive_palace switch.data matches 1 in switch:game run forceload add -46 -2078 -29 -1928
execute if score #rg_competitive_palace switch.data matches 1 in minecraft:overworld run forceload add -29 -2078 -12 -1928
execute if score #rg_competitive_palace switch.data matches 1 in switch:game run forceload add -29 -2078 -12 -1928
execute if score #rg_competitive_palace switch.data matches 1 in minecraft:overworld run forceload add -12 -2078 6 -1928
execute if score #rg_competitive_palace switch.data matches 1 in switch:game run forceload add -12 -2078 6 -1928
execute if score #rg_competitive_palace switch.data matches 1 in minecraft:overworld run forceload add 6 -2078 23 -1928
execute if score #rg_competitive_palace switch.data matches 1 in switch:game run forceload add 6 -2078 23 -1928
execute if score #rg_competitive_palace switch.data matches 1 in minecraft:overworld run forceload add 23 -2078 40 -1928
execute if score #rg_competitive_palace switch.data matches 1 in switch:game run forceload add 23 -2078 40 -1928
execute if score #rg_competitive_palace switch.data matches 1 in minecraft:overworld run forceload add 40 -2078 57 -1928
execute if score #rg_competitive_palace switch.data matches 1 in switch:game run forceload add 40 -2078 57 -1928
execute if score #rg_competitive_palace switch.data matches 1 in minecraft:overworld run forceload add 57 -2078 74 -1928
execute if score #rg_competitive_palace switch.data matches 1 in switch:game run forceload add 57 -2078 74 -1928
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome -63 65 -2078 -46 80 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome -63 81 -2078 -46 96 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome -63 97 -2078 -46 112 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome -63 113 -2078 -46 128 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome -63 129 -2078 -46 142 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome -46 65 -2078 -29 80 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome -46 81 -2078 -29 96 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome -46 97 -2078 -29 112 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome -46 113 -2078 -29 128 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome -46 129 -2078 -29 142 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome -29 65 -2078 -12 80 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome -29 81 -2078 -12 96 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome -29 97 -2078 -12 112 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome -29 113 -2078 -12 128 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome -29 129 -2078 -12 142 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome -12 65 -2078 6 80 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome -12 81 -2078 6 96 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome -12 97 -2078 6 112 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome -12 113 -2078 6 128 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome -12 129 -2078 6 142 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome 6 65 -2078 23 80 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome 6 81 -2078 23 96 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome 6 97 -2078 23 112 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome 6 113 -2078 23 128 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome 6 129 -2078 23 142 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome 23 65 -2078 40 80 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome 23 81 -2078 40 96 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome 23 97 -2078 40 112 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome 23 113 -2078 40 128 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome 23 129 -2078 40 142 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome 40 65 -2078 57 80 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome 40 81 -2078 57 96 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome 40 97 -2078 57 112 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome 40 113 -2078 57 128 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome 40 129 -2078 57 142 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome 57 65 -2078 74 80 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome 57 81 -2078 74 96 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome 57 97 -2078 74 112 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome 57 113 -2078 74 128 -1928 switch:competitive
execute if score #rg_competitive_palace switch.data matches 624 in switch:game run fillbiome 57 129 -2078 74 142 -1928 switch:competitive

execute if score #rg_competitive_palace switch.data matches 1 run scoreboard players set #rg_competitive_palace_y switch.data 65
execute if score #rg_competitive_palace switch.data matches 1 run scoreboard players set #rg_competitive_palace_mod switch.data 0
execute if score #rg_competitive_palace switch.data matches ..624 summon marker run function switch:maps/survival/competitive_palace/regeneration_on_marker

execute if score #rg_competitive_palace switch.data matches 625.. in switch:game run kill @e[type=item,x=5,y=65,z=-2003,distance=..1000]
execute if score #rg_competitive_palace switch.data matches 625.. run data remove storage switch:maps to_regenerate.competitive_palace

execute if score #rg_competitive_palace switch.data matches 625.. in minecraft:overworld run forceload remove -63 -2078 -46 -1928
execute if score #rg_competitive_palace switch.data matches 625.. in switch:game run forceload remove -63 -2078 -46 -1928
execute if score #rg_competitive_palace switch.data matches 625.. in minecraft:overworld run forceload remove -46 -2078 -29 -1928
execute if score #rg_competitive_palace switch.data matches 625.. in switch:game run forceload remove -46 -2078 -29 -1928
execute if score #rg_competitive_palace switch.data matches 625.. in minecraft:overworld run forceload remove -29 -2078 -12 -1928
execute if score #rg_competitive_palace switch.data matches 625.. in switch:game run forceload remove -29 -2078 -12 -1928
execute if score #rg_competitive_palace switch.data matches 625.. in minecraft:overworld run forceload remove -12 -2078 6 -1928
execute if score #rg_competitive_palace switch.data matches 625.. in switch:game run forceload remove -12 -2078 6 -1928
execute if score #rg_competitive_palace switch.data matches 625.. in minecraft:overworld run forceload remove 6 -2078 23 -1928
execute if score #rg_competitive_palace switch.data matches 625.. in switch:game run forceload remove 6 -2078 23 -1928
execute if score #rg_competitive_palace switch.data matches 625.. in minecraft:overworld run forceload remove 23 -2078 40 -1928
execute if score #rg_competitive_palace switch.data matches 625.. in switch:game run forceload remove 23 -2078 40 -1928
execute if score #rg_competitive_palace switch.data matches 625.. in minecraft:overworld run forceload remove 40 -2078 57 -1928
execute if score #rg_competitive_palace switch.data matches 625.. in switch:game run forceload remove 40 -2078 57 -1928
execute if score #rg_competitive_palace switch.data matches 625.. in minecraft:overworld run forceload remove 57 -2078 74 -1928
execute if score #rg_competitive_palace switch.data matches 625.. in switch:game run forceload remove 57 -2078 74 -1928

execute if score #rg_competitive_palace switch.data matches 625.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Palais de glace","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"31","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_competitive_palace switch.data matches 625.. run function switch:engine/log_message/apply {message:"Map `Palais de glace` just regenerated!"}

execute if score #rg_competitive_palace switch.data matches 625.. run scoreboard players reset #rg_competitive_palace switch.data
execute if score #rg_competitive_palace switch.data matches 1.. run schedule function switch:maps/survival/competitive_palace/regenerate 1t

execute unless score #rg_competitive_palace switch.data matches 1.. if score #state switch.competitive matches 1.. in switch:game run forceload add -16 -2048 15 -1985
execute unless score #rg_competitive_palace switch.data matches 1.. if score #state switch.competitive matches 1.. in switch:game run forceload add 16 -2016 63 -1985
execute unless score #rg_competitive_palace switch.data matches 1.. if score #state switch.competitive matches 1.. in switch:game run forceload add -48 -2016 -17 -1985

