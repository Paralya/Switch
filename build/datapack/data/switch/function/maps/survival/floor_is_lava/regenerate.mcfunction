
#> switch:maps/survival/floor_is_lava/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/floor_is_lava/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_floor_is_lava switch.data 1
execute if score #rg_floor_is_lava switch.data matches 1 run data modify storage switch:maps to_regenerate.floor_is_lava set value 2b
execute if score #rg_floor_is_lava switch.data matches 1 in minecraft:overworld run forceload add 8000 2000 8009 2100
execute if score #rg_floor_is_lava switch.data matches 1 in switch:game run forceload add 8000 2000 8009 2100
execute if score #rg_floor_is_lava switch.data matches 1 in minecraft:overworld run forceload add 8010 2000 8019 2100
execute if score #rg_floor_is_lava switch.data matches 1 in switch:game run forceload add 8010 2000 8019 2100
execute if score #rg_floor_is_lava switch.data matches 1 in minecraft:overworld run forceload add 8020 2000 8029 2100
execute if score #rg_floor_is_lava switch.data matches 1 in switch:game run forceload add 8020 2000 8029 2100
execute if score #rg_floor_is_lava switch.data matches 1 in minecraft:overworld run forceload add 8030 2000 8039 2100
execute if score #rg_floor_is_lava switch.data matches 1 in switch:game run forceload add 8030 2000 8039 2100
execute if score #rg_floor_is_lava switch.data matches 1 in minecraft:overworld run forceload add 8040 2000 8049 2100
execute if score #rg_floor_is_lava switch.data matches 1 in switch:game run forceload add 8040 2000 8049 2100
execute if score #rg_floor_is_lava switch.data matches 1 in minecraft:overworld run forceload add 8050 2000 8059 2100
execute if score #rg_floor_is_lava switch.data matches 1 in switch:game run forceload add 8050 2000 8059 2100
execute if score #rg_floor_is_lava switch.data matches 1 in minecraft:overworld run forceload add 8060 2000 8069 2100
execute if score #rg_floor_is_lava switch.data matches 1 in switch:game run forceload add 8060 2000 8069 2100
execute if score #rg_floor_is_lava switch.data matches 1 in minecraft:overworld run forceload add 8070 2000 8079 2100
execute if score #rg_floor_is_lava switch.data matches 1 in switch:game run forceload add 8070 2000 8079 2100
execute if score #rg_floor_is_lava switch.data matches 1 in minecraft:overworld run forceload add 8080 2000 8089 2100
execute if score #rg_floor_is_lava switch.data matches 1 in switch:game run forceload add 8080 2000 8089 2100
execute if score #rg_floor_is_lava switch.data matches 1 in minecraft:overworld run forceload add 8090 2000 8100 2100
execute if score #rg_floor_is_lava switch.data matches 1 in switch:game run forceload add 8090 2000 8100 2100

execute if score #rg_floor_is_lava switch.data matches 1 run scoreboard players set #rg_floor_is_lava_y switch.data 100
execute if score #rg_floor_is_lava switch.data matches 1 run scoreboard players set #rg_floor_is_lava_mod switch.data 0
execute if score #rg_floor_is_lava switch.data matches ..910 summon marker run function switch:maps/survival/floor_is_lava/regeneration_on_marker

execute if score #rg_floor_is_lava switch.data matches 911.. in switch:game run kill @e[type=item,x=8050,y=100,z=2050,distance=..1000]
execute if score #rg_floor_is_lava switch.data matches 911.. run data remove storage switch:maps to_regenerate.floor_is_lava

execute if score #rg_floor_is_lava switch.data matches 911.. in minecraft:overworld run forceload remove 8000 2000 8009 2100
execute if score #rg_floor_is_lava switch.data matches 911.. in switch:game run forceload remove 8000 2000 8009 2100
execute if score #rg_floor_is_lava switch.data matches 911.. in minecraft:overworld run forceload remove 8010 2000 8019 2100
execute if score #rg_floor_is_lava switch.data matches 911.. in switch:game run forceload remove 8010 2000 8019 2100
execute if score #rg_floor_is_lava switch.data matches 911.. in minecraft:overworld run forceload remove 8020 2000 8029 2100
execute if score #rg_floor_is_lava switch.data matches 911.. in switch:game run forceload remove 8020 2000 8029 2100
execute if score #rg_floor_is_lava switch.data matches 911.. in minecraft:overworld run forceload remove 8030 2000 8039 2100
execute if score #rg_floor_is_lava switch.data matches 911.. in switch:game run forceload remove 8030 2000 8039 2100
execute if score #rg_floor_is_lava switch.data matches 911.. in minecraft:overworld run forceload remove 8040 2000 8049 2100
execute if score #rg_floor_is_lava switch.data matches 911.. in switch:game run forceload remove 8040 2000 8049 2100
execute if score #rg_floor_is_lava switch.data matches 911.. in minecraft:overworld run forceload remove 8050 2000 8059 2100
execute if score #rg_floor_is_lava switch.data matches 911.. in switch:game run forceload remove 8050 2000 8059 2100
execute if score #rg_floor_is_lava switch.data matches 911.. in minecraft:overworld run forceload remove 8060 2000 8069 2100
execute if score #rg_floor_is_lava switch.data matches 911.. in switch:game run forceload remove 8060 2000 8069 2100
execute if score #rg_floor_is_lava switch.data matches 911.. in minecraft:overworld run forceload remove 8070 2000 8079 2100
execute if score #rg_floor_is_lava switch.data matches 911.. in switch:game run forceload remove 8070 2000 8079 2100
execute if score #rg_floor_is_lava switch.data matches 911.. in minecraft:overworld run forceload remove 8080 2000 8089 2100
execute if score #rg_floor_is_lava switch.data matches 911.. in switch:game run forceload remove 8080 2000 8089 2100
execute if score #rg_floor_is_lava switch.data matches 911.. in minecraft:overworld run forceload remove 8090 2000 8100 2100
execute if score #rg_floor_is_lava switch.data matches 911.. in switch:game run forceload remove 8090 2000 8100 2100

execute if score #rg_floor_is_lava switch.data matches 911.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"The floor is probably lava","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"45","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_floor_is_lava switch.data matches 911.. run function switch:engine/log_message/apply {message:"Map `The floor is probably lava` just regenerated!"}

execute if score #rg_floor_is_lava switch.data matches 911.. run scoreboard players reset #rg_floor_is_lava switch.data
execute if score #rg_floor_is_lava switch.data matches 1.. run schedule function switch:maps/survival/floor_is_lava/regenerate 1t

