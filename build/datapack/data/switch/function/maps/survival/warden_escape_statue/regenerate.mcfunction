
#> switch:maps/survival/warden_escape_statue/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/warden_escape_statue/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_warden_escape_statue switch.data 1
execute if score #rg_warden_escape_statue switch.data matches 1 run data modify storage switch:maps to_regenerate.warden_escape_statue set value 2b
execute if score #rg_warden_escape_statue switch.data matches 1 in minecraft:overworld run forceload add 0 8000 10 8106
execute if score #rg_warden_escape_statue switch.data matches 1 in switch:game run forceload add 0 8000 10 8106
execute if score #rg_warden_escape_statue switch.data matches 1 in minecraft:overworld run forceload add 11 8000 22 8106
execute if score #rg_warden_escape_statue switch.data matches 1 in switch:game run forceload add 11 8000 22 8106
execute if score #rg_warden_escape_statue switch.data matches 1 in minecraft:overworld run forceload add 23 8000 33 8106
execute if score #rg_warden_escape_statue switch.data matches 1 in switch:game run forceload add 23 8000 33 8106
execute if score #rg_warden_escape_statue switch.data matches 1 in minecraft:overworld run forceload add 34 8000 45 8106
execute if score #rg_warden_escape_statue switch.data matches 1 in switch:game run forceload add 34 8000 45 8106
execute if score #rg_warden_escape_statue switch.data matches 1 in minecraft:overworld run forceload add 46 8000 56 8106
execute if score #rg_warden_escape_statue switch.data matches 1 in switch:game run forceload add 46 8000 56 8106
execute if score #rg_warden_escape_statue switch.data matches 1 in minecraft:overworld run forceload add 57 8000 67 8106
execute if score #rg_warden_escape_statue switch.data matches 1 in switch:game run forceload add 57 8000 67 8106
execute if score #rg_warden_escape_statue switch.data matches 1 in minecraft:overworld run forceload add 68 8000 79 8106
execute if score #rg_warden_escape_statue switch.data matches 1 in switch:game run forceload add 68 8000 79 8106
execute if score #rg_warden_escape_statue switch.data matches 1 in minecraft:overworld run forceload add 80 8000 90 8106
execute if score #rg_warden_escape_statue switch.data matches 1 in switch:game run forceload add 80 8000 90 8106
execute if score #rg_warden_escape_statue switch.data matches 1 in minecraft:overworld run forceload add 91 8000 101 8106
execute if score #rg_warden_escape_statue switch.data matches 1 in switch:game run forceload add 91 8000 101 8106
execute if score #rg_warden_escape_statue switch.data matches 1 in minecraft:overworld run forceload add 102 8000 113 8106
execute if score #rg_warden_escape_statue switch.data matches 1 in switch:game run forceload add 102 8000 113 8106
execute if score #rg_warden_escape_statue switch.data matches 1 in minecraft:overworld run forceload add 114 8000 124 8106
execute if score #rg_warden_escape_statue switch.data matches 1 in switch:game run forceload add 114 8000 124 8106
execute if score #rg_warden_escape_statue switch.data matches 1 in minecraft:overworld run forceload add 125 8000 136 8106
execute if score #rg_warden_escape_statue switch.data matches 1 in switch:game run forceload add 125 8000 136 8106
execute if score #rg_warden_escape_statue switch.data matches 1 in minecraft:overworld run forceload add 137 8000 148 8106
execute if score #rg_warden_escape_statue switch.data matches 1 in switch:game run forceload add 137 8000 148 8106

execute if score #rg_warden_escape_statue switch.data matches 1 run scoreboard players set #rg_warden_escape_statue_y switch.data 100
execute if score #rg_warden_escape_statue switch.data matches 1 run scoreboard players set #rg_warden_escape_statue_mod switch.data 0
execute if score #rg_warden_escape_statue switch.data matches ..1612 summon marker run function switch:maps/survival/warden_escape_statue/regeneration_on_marker

execute if score #rg_warden_escape_statue switch.data matches 1613.. in switch:game run kill @e[type=item,x=74,y=100,z=8053,distance=..1000]
execute if score #rg_warden_escape_statue switch.data matches 1613.. run data remove storage switch:maps to_regenerate.warden_escape_statue

execute if score #rg_warden_escape_statue switch.data matches 1613.. in minecraft:overworld run forceload remove 0 8000 10 8106
execute if score #rg_warden_escape_statue switch.data matches 1613.. in switch:game run forceload remove 0 8000 10 8106
execute if score #rg_warden_escape_statue switch.data matches 1613.. in minecraft:overworld run forceload remove 11 8000 22 8106
execute if score #rg_warden_escape_statue switch.data matches 1613.. in switch:game run forceload remove 11 8000 22 8106
execute if score #rg_warden_escape_statue switch.data matches 1613.. in minecraft:overworld run forceload remove 23 8000 33 8106
execute if score #rg_warden_escape_statue switch.data matches 1613.. in switch:game run forceload remove 23 8000 33 8106
execute if score #rg_warden_escape_statue switch.data matches 1613.. in minecraft:overworld run forceload remove 34 8000 45 8106
execute if score #rg_warden_escape_statue switch.data matches 1613.. in switch:game run forceload remove 34 8000 45 8106
execute if score #rg_warden_escape_statue switch.data matches 1613.. in minecraft:overworld run forceload remove 46 8000 56 8106
execute if score #rg_warden_escape_statue switch.data matches 1613.. in switch:game run forceload remove 46 8000 56 8106
execute if score #rg_warden_escape_statue switch.data matches 1613.. in minecraft:overworld run forceload remove 57 8000 67 8106
execute if score #rg_warden_escape_statue switch.data matches 1613.. in switch:game run forceload remove 57 8000 67 8106
execute if score #rg_warden_escape_statue switch.data matches 1613.. in minecraft:overworld run forceload remove 68 8000 79 8106
execute if score #rg_warden_escape_statue switch.data matches 1613.. in switch:game run forceload remove 68 8000 79 8106
execute if score #rg_warden_escape_statue switch.data matches 1613.. in minecraft:overworld run forceload remove 80 8000 90 8106
execute if score #rg_warden_escape_statue switch.data matches 1613.. in switch:game run forceload remove 80 8000 90 8106
execute if score #rg_warden_escape_statue switch.data matches 1613.. in minecraft:overworld run forceload remove 91 8000 101 8106
execute if score #rg_warden_escape_statue switch.data matches 1613.. in switch:game run forceload remove 91 8000 101 8106
execute if score #rg_warden_escape_statue switch.data matches 1613.. in minecraft:overworld run forceload remove 102 8000 113 8106
execute if score #rg_warden_escape_statue switch.data matches 1613.. in switch:game run forceload remove 102 8000 113 8106
execute if score #rg_warden_escape_statue switch.data matches 1613.. in minecraft:overworld run forceload remove 114 8000 124 8106
execute if score #rg_warden_escape_statue switch.data matches 1613.. in switch:game run forceload remove 114 8000 124 8106
execute if score #rg_warden_escape_statue switch.data matches 1613.. in minecraft:overworld run forceload remove 125 8000 136 8106
execute if score #rg_warden_escape_statue switch.data matches 1613.. in switch:game run forceload remove 125 8000 136 8106
execute if score #rg_warden_escape_statue switch.data matches 1613.. in minecraft:overworld run forceload remove 137 8000 148 8106
execute if score #rg_warden_escape_statue switch.data matches 1613.. in switch:game run forceload remove 137 8000 148 8106

execute if score #rg_warden_escape_statue switch.data matches 1613.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Warden Escape Statue","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"1","color":"#FFA600"},{"text":"m","color":"#FFE60A"},{"text":"20","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_warden_escape_statue switch.data matches 1613.. run function switch:engine/log_message/apply {message:"Map `Warden Escape Statue` just regenerated!"}

execute if score #rg_warden_escape_statue switch.data matches 1613.. run scoreboard players reset #rg_warden_escape_statue switch.data
execute if score #rg_warden_escape_statue switch.data matches 1.. run schedule function switch:maps/survival/warden_escape_statue/regenerate 1t

