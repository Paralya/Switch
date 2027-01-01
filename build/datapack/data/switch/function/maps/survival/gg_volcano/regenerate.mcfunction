
#> switch:maps/survival/gg_volcano/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/gg_volcano/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_gg_volcano switch.data 1
execute if score #rg_gg_volcano switch.data matches 1 run data modify storage switch:maps to_regenerate.gg_volcano set value 2b
execute if score #rg_gg_volcano switch.data matches 1 in minecraft:overworld run forceload add 10124 8001 10131 8046
execute if score #rg_gg_volcano switch.data matches 1 in switch:game run forceload add 10124 8001 10131 8046
execute if score #rg_gg_volcano switch.data matches 1 in minecraft:overworld run forceload add 10132 8001 10139 8046
execute if score #rg_gg_volcano switch.data matches 1 in switch:game run forceload add 10132 8001 10139 8046
execute if score #rg_gg_volcano switch.data matches 1 in minecraft:overworld run forceload add 10140 8001 10147 8046
execute if score #rg_gg_volcano switch.data matches 1 in switch:game run forceload add 10140 8001 10147 8046
execute if score #rg_gg_volcano switch.data matches 1 in minecraft:overworld run forceload add 10148 8001 10155 8046
execute if score #rg_gg_volcano switch.data matches 1 in switch:game run forceload add 10148 8001 10155 8046
execute if score #rg_gg_volcano switch.data matches 1 in minecraft:overworld run forceload add 10156 8001 10164 8046
execute if score #rg_gg_volcano switch.data matches 1 in switch:game run forceload add 10156 8001 10164 8046

execute if score #rg_gg_volcano switch.data matches 1 run scoreboard players set #rg_gg_volcano_y switch.data 84
execute if score #rg_gg_volcano switch.data matches 1 run scoreboard players set #rg_gg_volcano_mod switch.data 0
execute if score #rg_gg_volcano switch.data matches ..265 summon marker run function switch:maps/survival/gg_volcano/regeneration_on_marker

execute if score #rg_gg_volcano switch.data matches 266.. in switch:game run kill @e[type=item,x=10144,y=84,z=8023,distance=..1000]
execute if score #rg_gg_volcano switch.data matches 266.. run data remove storage switch:maps to_regenerate.gg_volcano

execute if score #rg_gg_volcano switch.data matches 266.. in minecraft:overworld run forceload remove 10124 8001 10131 8046
execute if score #rg_gg_volcano switch.data matches 266.. in switch:game run forceload remove 10124 8001 10131 8046
execute if score #rg_gg_volcano switch.data matches 266.. in minecraft:overworld run forceload remove 10132 8001 10139 8046
execute if score #rg_gg_volcano switch.data matches 266.. in switch:game run forceload remove 10132 8001 10139 8046
execute if score #rg_gg_volcano switch.data matches 266.. in minecraft:overworld run forceload remove 10140 8001 10147 8046
execute if score #rg_gg_volcano switch.data matches 266.. in switch:game run forceload remove 10140 8001 10147 8046
execute if score #rg_gg_volcano switch.data matches 266.. in minecraft:overworld run forceload remove 10148 8001 10155 8046
execute if score #rg_gg_volcano switch.data matches 266.. in switch:game run forceload remove 10148 8001 10155 8046
execute if score #rg_gg_volcano switch.data matches 266.. in minecraft:overworld run forceload remove 10156 8001 10164 8046
execute if score #rg_gg_volcano switch.data matches 266.. in switch:game run forceload remove 10156 8001 10164 8046

execute if score #rg_gg_volcano switch.data matches 266.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Volcany-chan","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"13","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_gg_volcano switch.data matches 266.. run function switch:engine/log_message/apply {message:"Map `Volcany-chan` just regenerated!"}

execute if score #rg_gg_volcano switch.data matches 266.. run scoreboard players reset #rg_gg_volcano switch.data
execute if score #rg_gg_volcano switch.data matches 1.. run schedule function switch:maps/survival/gg_volcano/regenerate 1t

