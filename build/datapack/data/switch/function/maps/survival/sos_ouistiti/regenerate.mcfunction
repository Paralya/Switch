
#> switch:maps/survival/sos_ouistiti/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/sos_ouistiti/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_sos_ouistiti switch.data 1
execute if score #rg_sos_ouistiti switch.data matches 1 run data modify storage switch:maps to_regenerate.sos_ouistiti set value 2b
execute if score #rg_sos_ouistiti switch.data matches 1 in minecraft:overworld run forceload add 12000 -4000 12007 -3957
execute if score #rg_sos_ouistiti switch.data matches 1 in switch:game run forceload add 12000 -4000 12007 -3957
execute if score #rg_sos_ouistiti switch.data matches 1 in minecraft:overworld run forceload add 12008 -4000 12016 -3957
execute if score #rg_sos_ouistiti switch.data matches 1 in switch:game run forceload add 12008 -4000 12016 -3957
execute if score #rg_sos_ouistiti switch.data matches 1 in minecraft:overworld run forceload add 12017 -4000 12024 -3957
execute if score #rg_sos_ouistiti switch.data matches 1 in switch:game run forceload add 12017 -4000 12024 -3957
execute if score #rg_sos_ouistiti switch.data matches 1 in minecraft:overworld run forceload add 12025 -4000 12033 -3957
execute if score #rg_sos_ouistiti switch.data matches 1 in switch:game run forceload add 12025 -4000 12033 -3957
execute if score #rg_sos_ouistiti switch.data matches 1 in minecraft:overworld run forceload add 12034 -4000 12042 -3957
execute if score #rg_sos_ouistiti switch.data matches 1 in switch:game run forceload add 12034 -4000 12042 -3957

execute if score #rg_sos_ouistiti switch.data matches 1 run scoreboard players set #rg_sos_ouistiti_y switch.data 100
execute if score #rg_sos_ouistiti switch.data matches 1 run scoreboard players set #rg_sos_ouistiti_mod switch.data 0
execute if score #rg_sos_ouistiti switch.data matches ..530 summon marker run function switch:maps/survival/sos_ouistiti/regeneration_on_marker

execute if score #rg_sos_ouistiti switch.data matches 531.. in switch:game run kill @e[type=item,x=12021,y=100,z=-3978,distance=..1000]
execute if score #rg_sos_ouistiti switch.data matches 531.. run data remove storage switch:maps to_regenerate.sos_ouistiti

execute if score #rg_sos_ouistiti switch.data matches 531.. in minecraft:overworld run forceload remove 12000 -4000 12007 -3957
execute if score #rg_sos_ouistiti switch.data matches 531.. in switch:game run forceload remove 12000 -4000 12007 -3957
execute if score #rg_sos_ouistiti switch.data matches 531.. in minecraft:overworld run forceload remove 12008 -4000 12016 -3957
execute if score #rg_sos_ouistiti switch.data matches 531.. in switch:game run forceload remove 12008 -4000 12016 -3957
execute if score #rg_sos_ouistiti switch.data matches 531.. in minecraft:overworld run forceload remove 12017 -4000 12024 -3957
execute if score #rg_sos_ouistiti switch.data matches 531.. in switch:game run forceload remove 12017 -4000 12024 -3957
execute if score #rg_sos_ouistiti switch.data matches 531.. in minecraft:overworld run forceload remove 12025 -4000 12033 -3957
execute if score #rg_sos_ouistiti switch.data matches 531.. in switch:game run forceload remove 12025 -4000 12033 -3957
execute if score #rg_sos_ouistiti switch.data matches 531.. in minecraft:overworld run forceload remove 12034 -4000 12042 -3957
execute if score #rg_sos_ouistiti switch.data matches 531.. in switch:game run forceload remove 12034 -4000 12042 -3957

execute if score #rg_sos_ouistiti switch.data matches 531.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"SOS Ouistiti","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"26","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_sos_ouistiti switch.data matches 531.. run function switch:engine/log_message/apply {message:"Map `SOS Ouistiti` just regenerated!"}

execute if score #rg_sos_ouistiti switch.data matches 531.. run scoreboard players reset #rg_sos_ouistiti switch.data
execute if score #rg_sos_ouistiti switch.data matches 1.. run schedule function switch:maps/survival/sos_ouistiti/regenerate 1t

