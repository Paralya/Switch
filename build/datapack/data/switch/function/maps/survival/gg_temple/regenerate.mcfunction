
#> switch:maps/survival/gg_temple/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/gg_temple/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_gg_temple switch.data 1
execute if score #rg_gg_temple switch.data matches 1 run data modify storage switch:maps to_regenerate.gg_temple set value 2b
execute if score #rg_gg_temple switch.data matches 1 in minecraft:overworld run forceload add 10083 8001 10090 8046
execute if score #rg_gg_temple switch.data matches 1 in switch:game run forceload add 10083 8001 10090 8046
execute if score #rg_gg_temple switch.data matches 1 in minecraft:overworld run forceload add 10091 8001 10098 8046
execute if score #rg_gg_temple switch.data matches 1 in switch:game run forceload add 10091 8001 10098 8046
execute if score #rg_gg_temple switch.data matches 1 in minecraft:overworld run forceload add 10099 8001 10106 8046
execute if score #rg_gg_temple switch.data matches 1 in switch:game run forceload add 10099 8001 10106 8046
execute if score #rg_gg_temple switch.data matches 1 in minecraft:overworld run forceload add 10107 8001 10114 8046
execute if score #rg_gg_temple switch.data matches 1 in switch:game run forceload add 10107 8001 10114 8046
execute if score #rg_gg_temple switch.data matches 1 in minecraft:overworld run forceload add 10115 8001 10123 8046
execute if score #rg_gg_temple switch.data matches 1 in switch:game run forceload add 10115 8001 10123 8046

execute if score #rg_gg_temple switch.data matches 1 run scoreboard players set #rg_gg_temple_y switch.data 84
execute if score #rg_gg_temple switch.data matches 1 run scoreboard players set #rg_gg_temple_mod switch.data 0
execute if score #rg_gg_temple switch.data matches ..265 summon marker run function switch:maps/survival/gg_temple/regeneration_on_marker

execute if score #rg_gg_temple switch.data matches 266.. in switch:game run kill @e[type=item,x=10103,y=84,z=8023,distance=..1000]
execute if score #rg_gg_temple switch.data matches 266.. run data remove storage switch:maps to_regenerate.gg_temple

execute if score #rg_gg_temple switch.data matches 266.. in minecraft:overworld run forceload remove 10083 8001 10090 8046
execute if score #rg_gg_temple switch.data matches 266.. in switch:game run forceload remove 10083 8001 10090 8046
execute if score #rg_gg_temple switch.data matches 266.. in minecraft:overworld run forceload remove 10091 8001 10098 8046
execute if score #rg_gg_temple switch.data matches 266.. in switch:game run forceload remove 10091 8001 10098 8046
execute if score #rg_gg_temple switch.data matches 266.. in minecraft:overworld run forceload remove 10099 8001 10106 8046
execute if score #rg_gg_temple switch.data matches 266.. in switch:game run forceload remove 10099 8001 10106 8046
execute if score #rg_gg_temple switch.data matches 266.. in minecraft:overworld run forceload remove 10107 8001 10114 8046
execute if score #rg_gg_temple switch.data matches 266.. in switch:game run forceload remove 10107 8001 10114 8046
execute if score #rg_gg_temple switch.data matches 266.. in minecraft:overworld run forceload remove 10115 8001 10123 8046
execute if score #rg_gg_temple switch.data matches 266.. in switch:game run forceload remove 10115 8001 10123 8046

execute if score #rg_gg_temple switch.data matches 266.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Temple des Dieux","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"13","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_gg_temple switch.data matches 266.. run function switch:engine/log_message/apply {message:"Map `Temple des Dieux` just regenerated!"}

execute if score #rg_gg_temple switch.data matches 266.. run scoreboard players reset #rg_gg_temple switch.data
execute if score #rg_gg_temple switch.data matches 1.. run schedule function switch:maps/survival/gg_temple/regenerate 1t

