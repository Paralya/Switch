
#> switch:maps/survival/dark_forest_hills/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/dark_forest_hills/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_dark_forest_hills switch.data 1
execute if score #rg_dark_forest_hills switch.data matches 1 run data modify storage switch:maps to_regenerate.dark_forest_hills set value 2b
execute if score #rg_dark_forest_hills switch.data matches 1 in minecraft:overworld run forceload add 0 6000 5 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in switch:game run forceload add 0 6000 5 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in minecraft:overworld run forceload add 6 6000 11 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in switch:game run forceload add 6 6000 11 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in minecraft:overworld run forceload add 12 6000 18 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in switch:game run forceload add 12 6000 18 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in minecraft:overworld run forceload add 19 6000 24 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in switch:game run forceload add 19 6000 24 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in minecraft:overworld run forceload add 25 6000 30 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in switch:game run forceload add 25 6000 30 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in minecraft:overworld run forceload add 31 6000 36 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in switch:game run forceload add 31 6000 36 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in minecraft:overworld run forceload add 37 6000 43 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in switch:game run forceload add 37 6000 43 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in minecraft:overworld run forceload add 44 6000 49 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in switch:game run forceload add 44 6000 49 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in minecraft:overworld run forceload add 50 6000 55 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in switch:game run forceload add 50 6000 55 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in minecraft:overworld run forceload add 56 6000 61 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in switch:game run forceload add 56 6000 61 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in minecraft:overworld run forceload add 62 6000 67 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in switch:game run forceload add 62 6000 67 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in minecraft:overworld run forceload add 68 6000 74 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in switch:game run forceload add 68 6000 74 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in minecraft:overworld run forceload add 75 6000 80 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in switch:game run forceload add 75 6000 80 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in minecraft:overworld run forceload add 81 6000 86 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in switch:game run forceload add 81 6000 86 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in minecraft:overworld run forceload add 87 6000 92 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in switch:game run forceload add 87 6000 92 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in minecraft:overworld run forceload add 93 6000 98 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in switch:game run forceload add 93 6000 98 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in minecraft:overworld run forceload add 99 6000 105 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in switch:game run forceload add 99 6000 105 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in minecraft:overworld run forceload add 106 6000 111 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in switch:game run forceload add 106 6000 111 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in minecraft:overworld run forceload add 112 6000 117 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in switch:game run forceload add 112 6000 117 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in minecraft:overworld run forceload add 118 6000 123 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in switch:game run forceload add 118 6000 123 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in minecraft:overworld run forceload add 124 6000 130 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in switch:game run forceload add 124 6000 130 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in minecraft:overworld run forceload add 131 6000 136 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in switch:game run forceload add 131 6000 136 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in minecraft:overworld run forceload add 137 6000 143 6221
execute if score #rg_dark_forest_hills switch.data matches 1 in switch:game run forceload add 137 6000 143 6221

execute if score #rg_dark_forest_hills switch.data matches 1 run scoreboard players set #rg_dark_forest_hills_y switch.data 100
execute if score #rg_dark_forest_hills switch.data matches 1 run scoreboard players set #rg_dark_forest_hills_mod switch.data 0
execute if score #rg_dark_forest_hills switch.data matches ..1633 summon marker run function switch:maps/survival/dark_forest_hills/regeneration_on_marker

execute if score #rg_dark_forest_hills switch.data matches 1634.. in switch:game run kill @e[type=item,x=71,y=100,z=6110,distance=..1000]
execute if score #rg_dark_forest_hills switch.data matches 1634.. run data remove storage switch:maps to_regenerate.dark_forest_hills

execute if score #rg_dark_forest_hills switch.data matches 1634.. in minecraft:overworld run forceload remove 0 6000 5 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in switch:game run forceload remove 0 6000 5 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in minecraft:overworld run forceload remove 6 6000 11 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in switch:game run forceload remove 6 6000 11 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in minecraft:overworld run forceload remove 12 6000 18 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in switch:game run forceload remove 12 6000 18 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in minecraft:overworld run forceload remove 19 6000 24 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in switch:game run forceload remove 19 6000 24 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in minecraft:overworld run forceload remove 25 6000 30 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in switch:game run forceload remove 25 6000 30 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in minecraft:overworld run forceload remove 31 6000 36 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in switch:game run forceload remove 31 6000 36 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in minecraft:overworld run forceload remove 37 6000 43 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in switch:game run forceload remove 37 6000 43 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in minecraft:overworld run forceload remove 44 6000 49 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in switch:game run forceload remove 44 6000 49 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in minecraft:overworld run forceload remove 50 6000 55 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in switch:game run forceload remove 50 6000 55 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in minecraft:overworld run forceload remove 56 6000 61 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in switch:game run forceload remove 56 6000 61 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in minecraft:overworld run forceload remove 62 6000 67 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in switch:game run forceload remove 62 6000 67 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in minecraft:overworld run forceload remove 68 6000 74 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in switch:game run forceload remove 68 6000 74 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in minecraft:overworld run forceload remove 75 6000 80 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in switch:game run forceload remove 75 6000 80 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in minecraft:overworld run forceload remove 81 6000 86 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in switch:game run forceload remove 81 6000 86 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in minecraft:overworld run forceload remove 87 6000 92 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in switch:game run forceload remove 87 6000 92 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in minecraft:overworld run forceload remove 93 6000 98 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in switch:game run forceload remove 93 6000 98 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in minecraft:overworld run forceload remove 99 6000 105 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in switch:game run forceload remove 99 6000 105 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in minecraft:overworld run forceload remove 106 6000 111 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in switch:game run forceload remove 106 6000 111 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in minecraft:overworld run forceload remove 112 6000 117 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in switch:game run forceload remove 112 6000 117 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in minecraft:overworld run forceload remove 118 6000 123 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in switch:game run forceload remove 118 6000 123 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in minecraft:overworld run forceload remove 124 6000 130 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in switch:game run forceload remove 124 6000 130 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in minecraft:overworld run forceload remove 131 6000 136 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in switch:game run forceload remove 131 6000 136 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in minecraft:overworld run forceload remove 137 6000 143 6221
execute if score #rg_dark_forest_hills switch.data matches 1634.. in switch:game run forceload remove 137 6000 143 6221

execute if score #rg_dark_forest_hills switch.data matches 1634.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Dark Forest Hills","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"1","color":"#FFA600"},{"text":"m","color":"#FFE60A"},{"text":"21","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_dark_forest_hills switch.data matches 1634.. run function switch:engine/log_message/apply {message:"Map `Dark Forest Hills` just regenerated!"}

execute if score #rg_dark_forest_hills switch.data matches 1634.. run scoreboard players reset #rg_dark_forest_hills switch.data
execute if score #rg_dark_forest_hills switch.data matches 1.. run schedule function switch:maps/survival/dark_forest_hills/regenerate 1t

