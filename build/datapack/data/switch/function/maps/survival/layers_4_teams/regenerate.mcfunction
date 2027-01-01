
#> switch:maps/survival/layers_4_teams/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/layers_4_teams/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_layers_4_teams switch.data 1
execute if score #rg_layers_4_teams switch.data matches 1 run data modify storage switch:maps to_regenerate.layers_4_teams set value 2b
execute if score #rg_layers_4_teams switch.data matches 1 in minecraft:overworld run forceload add -6000 8000 -5994 8062
execute if score #rg_layers_4_teams switch.data matches 1 in switch:game run forceload add -6000 8000 -5994 8062
execute if score #rg_layers_4_teams switch.data matches 1 in minecraft:overworld run forceload add -5993 8000 -5987 8062
execute if score #rg_layers_4_teams switch.data matches 1 in switch:game run forceload add -5993 8000 -5987 8062
execute if score #rg_layers_4_teams switch.data matches 1 in minecraft:overworld run forceload add -5986 8000 -5979 8062
execute if score #rg_layers_4_teams switch.data matches 1 in switch:game run forceload add -5986 8000 -5979 8062
execute if score #rg_layers_4_teams switch.data matches 1 in minecraft:overworld run forceload add -5978 8000 -5972 8062
execute if score #rg_layers_4_teams switch.data matches 1 in switch:game run forceload add -5978 8000 -5972 8062
execute if score #rg_layers_4_teams switch.data matches 1 in minecraft:overworld run forceload add -5971 8000 -5964 8062
execute if score #rg_layers_4_teams switch.data matches 1 in switch:game run forceload add -5971 8000 -5964 8062

execute if score #rg_layers_4_teams switch.data matches 1 run scoreboard players set #rg_layers_4_teams_y switch.data 100
execute if score #rg_layers_4_teams switch.data matches 1 run scoreboard players set #rg_layers_4_teams_mod switch.data 0
execute if score #rg_layers_4_teams switch.data matches ..310 summon marker run function switch:maps/survival/layers_4_teams/regeneration_on_marker

execute if score #rg_layers_4_teams switch.data matches 311.. in switch:game run kill @e[type=item,x=-5982,y=100,z=8031,distance=..1000]
execute if score #rg_layers_4_teams switch.data matches 311.. run data remove storage switch:maps to_regenerate.layers_4_teams

execute if score #rg_layers_4_teams switch.data matches 311.. in minecraft:overworld run forceload remove -6000 8000 -5994 8062
execute if score #rg_layers_4_teams switch.data matches 311.. in switch:game run forceload remove -6000 8000 -5994 8062
execute if score #rg_layers_4_teams switch.data matches 311.. in minecraft:overworld run forceload remove -5993 8000 -5987 8062
execute if score #rg_layers_4_teams switch.data matches 311.. in switch:game run forceload remove -5993 8000 -5987 8062
execute if score #rg_layers_4_teams switch.data matches 311.. in minecraft:overworld run forceload remove -5986 8000 -5979 8062
execute if score #rg_layers_4_teams switch.data matches 311.. in switch:game run forceload remove -5986 8000 -5979 8062
execute if score #rg_layers_4_teams switch.data matches 311.. in minecraft:overworld run forceload remove -5978 8000 -5972 8062
execute if score #rg_layers_4_teams switch.data matches 311.. in switch:game run forceload remove -5978 8000 -5972 8062
execute if score #rg_layers_4_teams switch.data matches 311.. in minecraft:overworld run forceload remove -5971 8000 -5964 8062
execute if score #rg_layers_4_teams switch.data matches 311.. in switch:game run forceload remove -5971 8000 -5964 8062

execute if score #rg_layers_4_teams switch.data matches 311.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Layers 4 Teams","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"15","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_layers_4_teams switch.data matches 311.. run function switch:engine/log_message/apply {message:"Map `Layers 4 Teams` just regenerated!"}

execute if score #rg_layers_4_teams switch.data matches 311.. run scoreboard players reset #rg_layers_4_teams switch.data
execute if score #rg_layers_4_teams switch.data matches 1.. run schedule function switch:maps/survival/layers_4_teams/regenerate 1t

