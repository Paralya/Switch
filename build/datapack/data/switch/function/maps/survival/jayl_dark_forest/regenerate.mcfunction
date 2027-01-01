
#> switch:maps/survival/jayl_dark_forest/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/jayl_dark_forest/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_jayl_dark_forest switch.data 1
execute if score #rg_jayl_dark_forest switch.data matches 1 run data modify storage switch:maps to_regenerate.jayl_dark_forest set value 2b
execute if score #rg_jayl_dark_forest switch.data matches 1 in minecraft:overworld run forceload add 6000 4000 6009 4127
execute if score #rg_jayl_dark_forest switch.data matches 1 in switch:game run forceload add 6000 4000 6009 4127
execute if score #rg_jayl_dark_forest switch.data matches 1 in minecraft:overworld run forceload add 6010 4000 6020 4127
execute if score #rg_jayl_dark_forest switch.data matches 1 in switch:game run forceload add 6010 4000 6020 4127
execute if score #rg_jayl_dark_forest switch.data matches 1 in minecraft:overworld run forceload add 6021 4000 6030 4127
execute if score #rg_jayl_dark_forest switch.data matches 1 in switch:game run forceload add 6021 4000 6030 4127
execute if score #rg_jayl_dark_forest switch.data matches 1 in minecraft:overworld run forceload add 6031 4000 6041 4127
execute if score #rg_jayl_dark_forest switch.data matches 1 in switch:game run forceload add 6031 4000 6041 4127
execute if score #rg_jayl_dark_forest switch.data matches 1 in minecraft:overworld run forceload add 6042 4000 6051 4127
execute if score #rg_jayl_dark_forest switch.data matches 1 in switch:game run forceload add 6042 4000 6051 4127
execute if score #rg_jayl_dark_forest switch.data matches 1 in minecraft:overworld run forceload add 6052 4000 6061 4127
execute if score #rg_jayl_dark_forest switch.data matches 1 in switch:game run forceload add 6052 4000 6061 4127
execute if score #rg_jayl_dark_forest switch.data matches 1 in minecraft:overworld run forceload add 6062 4000 6072 4127
execute if score #rg_jayl_dark_forest switch.data matches 1 in switch:game run forceload add 6062 4000 6072 4127
execute if score #rg_jayl_dark_forest switch.data matches 1 in minecraft:overworld run forceload add 6073 4000 6082 4127
execute if score #rg_jayl_dark_forest switch.data matches 1 in switch:game run forceload add 6073 4000 6082 4127
execute if score #rg_jayl_dark_forest switch.data matches 1 in minecraft:overworld run forceload add 6083 4000 6093 4127
execute if score #rg_jayl_dark_forest switch.data matches 1 in switch:game run forceload add 6083 4000 6093 4127
execute if score #rg_jayl_dark_forest switch.data matches 1 in minecraft:overworld run forceload add 6094 4000 6103 4127
execute if score #rg_jayl_dark_forest switch.data matches 1 in switch:game run forceload add 6094 4000 6103 4127
execute if score #rg_jayl_dark_forest switch.data matches 1 in minecraft:overworld run forceload add 6104 4000 6113 4127
execute if score #rg_jayl_dark_forest switch.data matches 1 in switch:game run forceload add 6104 4000 6113 4127
execute if score #rg_jayl_dark_forest switch.data matches 1 in minecraft:overworld run forceload add 6114 4000 6124 4127
execute if score #rg_jayl_dark_forest switch.data matches 1 in switch:game run forceload add 6114 4000 6124 4127
execute if score #rg_jayl_dark_forest switch.data matches 1 in minecraft:overworld run forceload add 6125 4000 6134 4127
execute if score #rg_jayl_dark_forest switch.data matches 1 in switch:game run forceload add 6125 4000 6134 4127
execute if score #rg_jayl_dark_forest switch.data matches 1 in minecraft:overworld run forceload add 6135 4000 6144 4127
execute if score #rg_jayl_dark_forest switch.data matches 1 in switch:game run forceload add 6135 4000 6144 4127
execute if score #rg_jayl_dark_forest switch.data matches 1 in minecraft:overworld run forceload add 6145 4000 6155 4127
execute if score #rg_jayl_dark_forest switch.data matches 1 in switch:game run forceload add 6145 4000 6155 4127
execute if score #rg_jayl_dark_forest switch.data matches 1 in minecraft:overworld run forceload add 6156 4000 6165 4127
execute if score #rg_jayl_dark_forest switch.data matches 1 in switch:game run forceload add 6156 4000 6165 4127
execute if score #rg_jayl_dark_forest switch.data matches 1 in minecraft:overworld run forceload add 6166 4000 6176 4127
execute if score #rg_jayl_dark_forest switch.data matches 1 in switch:game run forceload add 6166 4000 6176 4127
execute if score #rg_jayl_dark_forest switch.data matches 1 in minecraft:overworld run forceload add 6177 4000 6187 4127
execute if score #rg_jayl_dark_forest switch.data matches 1 in switch:game run forceload add 6177 4000 6187 4127

execute if score #rg_jayl_dark_forest switch.data matches 1 run scoreboard players set #rg_jayl_dark_forest_y switch.data 100
execute if score #rg_jayl_dark_forest switch.data matches 1 run scoreboard players set #rg_jayl_dark_forest_mod switch.data 0
execute if score #rg_jayl_dark_forest switch.data matches ..1638 summon marker run function switch:maps/survival/jayl_dark_forest/regeneration_on_marker

execute if score #rg_jayl_dark_forest switch.data matches 1639.. in switch:game run kill @e[type=item,x=6093,y=100,z=4063,distance=..1000]
execute if score #rg_jayl_dark_forest switch.data matches 1639.. run data remove storage switch:maps to_regenerate.jayl_dark_forest

execute if score #rg_jayl_dark_forest switch.data matches 1639.. in minecraft:overworld run forceload remove 6000 4000 6009 4127
execute if score #rg_jayl_dark_forest switch.data matches 1639.. in switch:game run forceload remove 6000 4000 6009 4127
execute if score #rg_jayl_dark_forest switch.data matches 1639.. in minecraft:overworld run forceload remove 6010 4000 6020 4127
execute if score #rg_jayl_dark_forest switch.data matches 1639.. in switch:game run forceload remove 6010 4000 6020 4127
execute if score #rg_jayl_dark_forest switch.data matches 1639.. in minecraft:overworld run forceload remove 6021 4000 6030 4127
execute if score #rg_jayl_dark_forest switch.data matches 1639.. in switch:game run forceload remove 6021 4000 6030 4127
execute if score #rg_jayl_dark_forest switch.data matches 1639.. in minecraft:overworld run forceload remove 6031 4000 6041 4127
execute if score #rg_jayl_dark_forest switch.data matches 1639.. in switch:game run forceload remove 6031 4000 6041 4127
execute if score #rg_jayl_dark_forest switch.data matches 1639.. in minecraft:overworld run forceload remove 6042 4000 6051 4127
execute if score #rg_jayl_dark_forest switch.data matches 1639.. in switch:game run forceload remove 6042 4000 6051 4127
execute if score #rg_jayl_dark_forest switch.data matches 1639.. in minecraft:overworld run forceload remove 6052 4000 6061 4127
execute if score #rg_jayl_dark_forest switch.data matches 1639.. in switch:game run forceload remove 6052 4000 6061 4127
execute if score #rg_jayl_dark_forest switch.data matches 1639.. in minecraft:overworld run forceload remove 6062 4000 6072 4127
execute if score #rg_jayl_dark_forest switch.data matches 1639.. in switch:game run forceload remove 6062 4000 6072 4127
execute if score #rg_jayl_dark_forest switch.data matches 1639.. in minecraft:overworld run forceload remove 6073 4000 6082 4127
execute if score #rg_jayl_dark_forest switch.data matches 1639.. in switch:game run forceload remove 6073 4000 6082 4127
execute if score #rg_jayl_dark_forest switch.data matches 1639.. in minecraft:overworld run forceload remove 6083 4000 6093 4127
execute if score #rg_jayl_dark_forest switch.data matches 1639.. in switch:game run forceload remove 6083 4000 6093 4127
execute if score #rg_jayl_dark_forest switch.data matches 1639.. in minecraft:overworld run forceload remove 6094 4000 6103 4127
execute if score #rg_jayl_dark_forest switch.data matches 1639.. in switch:game run forceload remove 6094 4000 6103 4127
execute if score #rg_jayl_dark_forest switch.data matches 1639.. in minecraft:overworld run forceload remove 6104 4000 6113 4127
execute if score #rg_jayl_dark_forest switch.data matches 1639.. in switch:game run forceload remove 6104 4000 6113 4127
execute if score #rg_jayl_dark_forest switch.data matches 1639.. in minecraft:overworld run forceload remove 6114 4000 6124 4127
execute if score #rg_jayl_dark_forest switch.data matches 1639.. in switch:game run forceload remove 6114 4000 6124 4127
execute if score #rg_jayl_dark_forest switch.data matches 1639.. in minecraft:overworld run forceload remove 6125 4000 6134 4127
execute if score #rg_jayl_dark_forest switch.data matches 1639.. in switch:game run forceload remove 6125 4000 6134 4127
execute if score #rg_jayl_dark_forest switch.data matches 1639.. in minecraft:overworld run forceload remove 6135 4000 6144 4127
execute if score #rg_jayl_dark_forest switch.data matches 1639.. in switch:game run forceload remove 6135 4000 6144 4127
execute if score #rg_jayl_dark_forest switch.data matches 1639.. in minecraft:overworld run forceload remove 6145 4000 6155 4127
execute if score #rg_jayl_dark_forest switch.data matches 1639.. in switch:game run forceload remove 6145 4000 6155 4127
execute if score #rg_jayl_dark_forest switch.data matches 1639.. in minecraft:overworld run forceload remove 6156 4000 6165 4127
execute if score #rg_jayl_dark_forest switch.data matches 1639.. in switch:game run forceload remove 6156 4000 6165 4127
execute if score #rg_jayl_dark_forest switch.data matches 1639.. in minecraft:overworld run forceload remove 6166 4000 6176 4127
execute if score #rg_jayl_dark_forest switch.data matches 1639.. in switch:game run forceload remove 6166 4000 6176 4127
execute if score #rg_jayl_dark_forest switch.data matches 1639.. in minecraft:overworld run forceload remove 6177 4000 6187 4127
execute if score #rg_jayl_dark_forest switch.data matches 1639.. in switch:game run forceload remove 6177 4000 6187 4127

execute if score #rg_jayl_dark_forest switch.data matches 1639.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Jayl Dark Forest","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"1","color":"#FFA600"},{"text":"m","color":"#FFE60A"},{"text":"21","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_jayl_dark_forest switch.data matches 1639.. run function switch:engine/log_message/apply {message:"Map `Jayl Dark Forest` just regenerated!"}

execute if score #rg_jayl_dark_forest switch.data matches 1639.. run scoreboard players reset #rg_jayl_dark_forest switch.data
execute if score #rg_jayl_dark_forest switch.data matches 1.. run schedule function switch:maps/survival/jayl_dark_forest/regenerate 1t

