
#> switch:maps/survival/leather_boots/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/leather_boots/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_leather_boots switch.data 1
execute if score #rg_leather_boots switch.data matches 1 run data modify storage switch:maps to_regenerate.leather_boots set value 2b
execute if score #rg_leather_boots switch.data matches 1 in minecraft:overworld run forceload add 8000 4000 8009 4100
execute if score #rg_leather_boots switch.data matches 1 in switch:game run forceload add 8000 4000 8009 4100
execute if score #rg_leather_boots switch.data matches 1 in minecraft:overworld run forceload add 8010 4000 8019 4100
execute if score #rg_leather_boots switch.data matches 1 in switch:game run forceload add 8010 4000 8019 4100
execute if score #rg_leather_boots switch.data matches 1 in minecraft:overworld run forceload add 8020 4000 8029 4100
execute if score #rg_leather_boots switch.data matches 1 in switch:game run forceload add 8020 4000 8029 4100
execute if score #rg_leather_boots switch.data matches 1 in minecraft:overworld run forceload add 8030 4000 8039 4100
execute if score #rg_leather_boots switch.data matches 1 in switch:game run forceload add 8030 4000 8039 4100
execute if score #rg_leather_boots switch.data matches 1 in minecraft:overworld run forceload add 8040 4000 8049 4100
execute if score #rg_leather_boots switch.data matches 1 in switch:game run forceload add 8040 4000 8049 4100
execute if score #rg_leather_boots switch.data matches 1 in minecraft:overworld run forceload add 8050 4000 8059 4100
execute if score #rg_leather_boots switch.data matches 1 in switch:game run forceload add 8050 4000 8059 4100
execute if score #rg_leather_boots switch.data matches 1 in minecraft:overworld run forceload add 8060 4000 8069 4100
execute if score #rg_leather_boots switch.data matches 1 in switch:game run forceload add 8060 4000 8069 4100
execute if score #rg_leather_boots switch.data matches 1 in minecraft:overworld run forceload add 8070 4000 8079 4100
execute if score #rg_leather_boots switch.data matches 1 in switch:game run forceload add 8070 4000 8079 4100
execute if score #rg_leather_boots switch.data matches 1 in minecraft:overworld run forceload add 8080 4000 8089 4100
execute if score #rg_leather_boots switch.data matches 1 in switch:game run forceload add 8080 4000 8089 4100
execute if score #rg_leather_boots switch.data matches 1 in minecraft:overworld run forceload add 8090 4000 8100 4100
execute if score #rg_leather_boots switch.data matches 1 in switch:game run forceload add 8090 4000 8100 4100

execute if score #rg_leather_boots switch.data matches 1 run scoreboard players set #rg_leather_boots_y switch.data 100
execute if score #rg_leather_boots switch.data matches 1 run scoreboard players set #rg_leather_boots_mod switch.data 0
execute if score #rg_leather_boots switch.data matches ..910 summon marker run function switch:maps/survival/leather_boots/regeneration_on_marker

execute if score #rg_leather_boots switch.data matches 911.. in switch:game run kill @e[type=item,x=8050,y=100,z=4050,distance=..1000]
execute if score #rg_leather_boots switch.data matches 911.. run data remove storage switch:maps to_regenerate.leather_boots

execute if score #rg_leather_boots switch.data matches 911.. in minecraft:overworld run forceload remove 8000 4000 8009 4100
execute if score #rg_leather_boots switch.data matches 911.. in switch:game run forceload remove 8000 4000 8009 4100
execute if score #rg_leather_boots switch.data matches 911.. in minecraft:overworld run forceload remove 8010 4000 8019 4100
execute if score #rg_leather_boots switch.data matches 911.. in switch:game run forceload remove 8010 4000 8019 4100
execute if score #rg_leather_boots switch.data matches 911.. in minecraft:overworld run forceload remove 8020 4000 8029 4100
execute if score #rg_leather_boots switch.data matches 911.. in switch:game run forceload remove 8020 4000 8029 4100
execute if score #rg_leather_boots switch.data matches 911.. in minecraft:overworld run forceload remove 8030 4000 8039 4100
execute if score #rg_leather_boots switch.data matches 911.. in switch:game run forceload remove 8030 4000 8039 4100
execute if score #rg_leather_boots switch.data matches 911.. in minecraft:overworld run forceload remove 8040 4000 8049 4100
execute if score #rg_leather_boots switch.data matches 911.. in switch:game run forceload remove 8040 4000 8049 4100
execute if score #rg_leather_boots switch.data matches 911.. in minecraft:overworld run forceload remove 8050 4000 8059 4100
execute if score #rg_leather_boots switch.data matches 911.. in switch:game run forceload remove 8050 4000 8059 4100
execute if score #rg_leather_boots switch.data matches 911.. in minecraft:overworld run forceload remove 8060 4000 8069 4100
execute if score #rg_leather_boots switch.data matches 911.. in switch:game run forceload remove 8060 4000 8069 4100
execute if score #rg_leather_boots switch.data matches 911.. in minecraft:overworld run forceload remove 8070 4000 8079 4100
execute if score #rg_leather_boots switch.data matches 911.. in switch:game run forceload remove 8070 4000 8079 4100
execute if score #rg_leather_boots switch.data matches 911.. in minecraft:overworld run forceload remove 8080 4000 8089 4100
execute if score #rg_leather_boots switch.data matches 911.. in switch:game run forceload remove 8080 4000 8089 4100
execute if score #rg_leather_boots switch.data matches 911.. in minecraft:overworld run forceload remove 8090 4000 8100 4100
execute if score #rg_leather_boots switch.data matches 911.. in switch:game run forceload remove 8090 4000 8100 4100

execute if score #rg_leather_boots switch.data matches 911.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Where're my leather boots?","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"45","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_leather_boots switch.data matches 911.. run function switch:engine/log_message/apply {message:"Map `Where're my leather boots?` just regenerated!"}

execute if score #rg_leather_boots switch.data matches 911.. run scoreboard players reset #rg_leather_boots switch.data
execute if score #rg_leather_boots switch.data matches 1.. run schedule function switch:maps/survival/leather_boots/regenerate 1t

