
#> switch:maps/survival/memory_mine/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/memory_mine/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_memory_mine switch.data 1
execute if score #rg_memory_mine switch.data matches 1 run data modify storage switch:maps to_regenerate.memory_mine set value 2b
execute if score #rg_memory_mine switch.data matches 1 in minecraft:overworld run forceload add -6000 -12000 -5994 -11964
execute if score #rg_memory_mine switch.data matches 1 in switch:game run forceload add -6000 -12000 -5994 -11964
execute if score #rg_memory_mine switch.data matches 1 in minecraft:overworld run forceload add -5993 -12000 -5987 -11964
execute if score #rg_memory_mine switch.data matches 1 in switch:game run forceload add -5993 -12000 -5987 -11964
execute if score #rg_memory_mine switch.data matches 1 in minecraft:overworld run forceload add -5986 -12000 -5979 -11964
execute if score #rg_memory_mine switch.data matches 1 in switch:game run forceload add -5986 -12000 -5979 -11964
execute if score #rg_memory_mine switch.data matches 1 in minecraft:overworld run forceload add -5978 -12000 -5971 -11964
execute if score #rg_memory_mine switch.data matches 1 in switch:game run forceload add -5978 -12000 -5971 -11964

execute if score #rg_memory_mine switch.data matches 1 run scoreboard players set #rg_memory_mine_y switch.data 100
execute if score #rg_memory_mine switch.data matches 1 run scoreboard players set #rg_memory_mine_mod switch.data 0
execute if score #rg_memory_mine switch.data matches ..68 summon marker run function switch:maps/survival/memory_mine/regeneration_on_marker

execute if score #rg_memory_mine switch.data matches 69.. in switch:game run kill @e[type=item,x=-5985,y=100,z=-11982,distance=..1000]
execute if score #rg_memory_mine switch.data matches 69.. run data remove storage switch:maps to_regenerate.memory_mine

execute if score #rg_memory_mine switch.data matches 69.. in minecraft:overworld run forceload remove -6000 -12000 -5994 -11964
execute if score #rg_memory_mine switch.data matches 69.. in switch:game run forceload remove -6000 -12000 -5994 -11964
execute if score #rg_memory_mine switch.data matches 69.. in minecraft:overworld run forceload remove -5993 -12000 -5987 -11964
execute if score #rg_memory_mine switch.data matches 69.. in switch:game run forceload remove -5993 -12000 -5987 -11964
execute if score #rg_memory_mine switch.data matches 69.. in minecraft:overworld run forceload remove -5986 -12000 -5979 -11964
execute if score #rg_memory_mine switch.data matches 69.. in switch:game run forceload remove -5986 -12000 -5979 -11964
execute if score #rg_memory_mine switch.data matches 69.. in minecraft:overworld run forceload remove -5978 -12000 -5971 -11964
execute if score #rg_memory_mine switch.data matches 69.. in switch:game run forceload remove -5978 -12000 -5971 -11964

execute if score #rg_memory_mine switch.data matches 69.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Memory Mine","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"3","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_memory_mine switch.data matches 69.. run function switch:engine/log_message/apply {message:"Map `Memory Mine` just regenerated!"}

execute if score #rg_memory_mine switch.data matches 69.. run scoreboard players reset #rg_memory_mine switch.data
execute if score #rg_memory_mine switch.data matches 1.. run schedule function switch:maps/survival/memory_mine/regenerate 1t

