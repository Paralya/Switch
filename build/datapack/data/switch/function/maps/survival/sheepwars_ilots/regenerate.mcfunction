
#> switch:maps/survival/sheepwars_ilots/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/sheepwars_ilots/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_sheepwars_ilots switch.data 1
execute if score #rg_sheepwars_ilots switch.data matches 1 run data modify storage switch:maps to_regenerate.sheepwars_ilots set value 2b
execute if score #rg_sheepwars_ilots switch.data matches 1 in minecraft:overworld run forceload add -12000 -2000 -11993 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1 in switch:game run forceload add -12000 -2000 -11993 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1 in minecraft:overworld run forceload add -11992 -2000 -11984 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1 in switch:game run forceload add -11992 -2000 -11984 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1 in minecraft:overworld run forceload add -11983 -2000 -11976 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1 in switch:game run forceload add -11983 -2000 -11976 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1 in minecraft:overworld run forceload add -11975 -2000 -11968 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1 in switch:game run forceload add -11975 -2000 -11968 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1 in minecraft:overworld run forceload add -11967 -2000 -11959 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1 in switch:game run forceload add -11967 -2000 -11959 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1 in minecraft:overworld run forceload add -11958 -2000 -11951 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1 in switch:game run forceload add -11958 -2000 -11951 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1 in minecraft:overworld run forceload add -11950 -2000 -11942 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1 in switch:game run forceload add -11950 -2000 -11942 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1 in minecraft:overworld run forceload add -11941 -2000 -11934 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1 in switch:game run forceload add -11941 -2000 -11934 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1 in minecraft:overworld run forceload add -11933 -2000 -11926 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1 in switch:game run forceload add -11933 -2000 -11926 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1 in minecraft:overworld run forceload add -11925 -2000 -11917 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1 in switch:game run forceload add -11925 -2000 -11917 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1 in minecraft:overworld run forceload add -11916 -2000 -11908 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1 in switch:game run forceload add -11916 -2000 -11908 -1878

execute if score #rg_sheepwars_ilots switch.data matches 1 run scoreboard players set #rg_sheepwars_ilots_y switch.data 100
execute if score #rg_sheepwars_ilots switch.data matches 1 run scoreboard players set #rg_sheepwars_ilots_mod switch.data 0
execute if score #rg_sheepwars_ilots switch.data matches ..1034 summon marker run function switch:maps/survival/sheepwars_ilots/regeneration_on_marker

execute if score #rg_sheepwars_ilots switch.data matches 1035.. in switch:game run kill @e[type=item,x=-11954,y=100,z=-1939,distance=..1000]
execute if score #rg_sheepwars_ilots switch.data matches 1035.. run data remove storage switch:maps to_regenerate.sheepwars_ilots

execute if score #rg_sheepwars_ilots switch.data matches 1035.. in minecraft:overworld run forceload remove -12000 -2000 -11993 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1035.. in switch:game run forceload remove -12000 -2000 -11993 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1035.. in minecraft:overworld run forceload remove -11992 -2000 -11984 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1035.. in switch:game run forceload remove -11992 -2000 -11984 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1035.. in minecraft:overworld run forceload remove -11983 -2000 -11976 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1035.. in switch:game run forceload remove -11983 -2000 -11976 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1035.. in minecraft:overworld run forceload remove -11975 -2000 -11968 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1035.. in switch:game run forceload remove -11975 -2000 -11968 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1035.. in minecraft:overworld run forceload remove -11967 -2000 -11959 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1035.. in switch:game run forceload remove -11967 -2000 -11959 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1035.. in minecraft:overworld run forceload remove -11958 -2000 -11951 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1035.. in switch:game run forceload remove -11958 -2000 -11951 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1035.. in minecraft:overworld run forceload remove -11950 -2000 -11942 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1035.. in switch:game run forceload remove -11950 -2000 -11942 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1035.. in minecraft:overworld run forceload remove -11941 -2000 -11934 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1035.. in switch:game run forceload remove -11941 -2000 -11934 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1035.. in minecraft:overworld run forceload remove -11933 -2000 -11926 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1035.. in switch:game run forceload remove -11933 -2000 -11926 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1035.. in minecraft:overworld run forceload remove -11925 -2000 -11917 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1035.. in switch:game run forceload remove -11925 -2000 -11917 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1035.. in minecraft:overworld run forceload remove -11916 -2000 -11908 -1878
execute if score #rg_sheepwars_ilots switch.data matches 1035.. in switch:game run forceload remove -11916 -2000 -11908 -1878

execute if score #rg_sheepwars_ilots switch.data matches 1035.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Sheepwars Ilots","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"51","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_sheepwars_ilots switch.data matches 1035.. run function switch:engine/log_message/apply {message:"Map `Sheepwars Ilots` just regenerated!"}

execute if score #rg_sheepwars_ilots switch.data matches 1035.. run scoreboard players reset #rg_sheepwars_ilots switch.data
execute if score #rg_sheepwars_ilots switch.data matches 1.. run schedule function switch:maps/survival/sheepwars_ilots/regenerate 1t

