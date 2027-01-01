
#> switch:maps/survival/ocean_waste/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/ocean_waste/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_ocean_waste switch.data 1
execute if score #rg_ocean_waste switch.data matches 1 run data modify storage switch:maps to_regenerate.ocean_waste set value 2b
execute if score #rg_ocean_waste switch.data matches 1 in minecraft:overworld run forceload add 8000 6000 8009 6100
execute if score #rg_ocean_waste switch.data matches 1 in switch:game run forceload add 8000 6000 8009 6100
execute if score #rg_ocean_waste switch.data matches 1 in minecraft:overworld run forceload add 8010 6000 8019 6100
execute if score #rg_ocean_waste switch.data matches 1 in switch:game run forceload add 8010 6000 8019 6100
execute if score #rg_ocean_waste switch.data matches 1 in minecraft:overworld run forceload add 8020 6000 8029 6100
execute if score #rg_ocean_waste switch.data matches 1 in switch:game run forceload add 8020 6000 8029 6100
execute if score #rg_ocean_waste switch.data matches 1 in minecraft:overworld run forceload add 8030 6000 8039 6100
execute if score #rg_ocean_waste switch.data matches 1 in switch:game run forceload add 8030 6000 8039 6100
execute if score #rg_ocean_waste switch.data matches 1 in minecraft:overworld run forceload add 8040 6000 8049 6100
execute if score #rg_ocean_waste switch.data matches 1 in switch:game run forceload add 8040 6000 8049 6100
execute if score #rg_ocean_waste switch.data matches 1 in minecraft:overworld run forceload add 8050 6000 8059 6100
execute if score #rg_ocean_waste switch.data matches 1 in switch:game run forceload add 8050 6000 8059 6100
execute if score #rg_ocean_waste switch.data matches 1 in minecraft:overworld run forceload add 8060 6000 8069 6100
execute if score #rg_ocean_waste switch.data matches 1 in switch:game run forceload add 8060 6000 8069 6100
execute if score #rg_ocean_waste switch.data matches 1 in minecraft:overworld run forceload add 8070 6000 8079 6100
execute if score #rg_ocean_waste switch.data matches 1 in switch:game run forceload add 8070 6000 8079 6100
execute if score #rg_ocean_waste switch.data matches 1 in minecraft:overworld run forceload add 8080 6000 8089 6100
execute if score #rg_ocean_waste switch.data matches 1 in switch:game run forceload add 8080 6000 8089 6100
execute if score #rg_ocean_waste switch.data matches 1 in minecraft:overworld run forceload add 8090 6000 8100 6100
execute if score #rg_ocean_waste switch.data matches 1 in switch:game run forceload add 8090 6000 8100 6100

execute if score #rg_ocean_waste switch.data matches 1 run scoreboard players set #rg_ocean_waste_y switch.data 100
execute if score #rg_ocean_waste switch.data matches 1 run scoreboard players set #rg_ocean_waste_mod switch.data 0
execute if score #rg_ocean_waste switch.data matches ..910 summon marker run function switch:maps/survival/ocean_waste/regeneration_on_marker

execute if score #rg_ocean_waste switch.data matches 911.. in switch:game run kill @e[type=item,x=8050,y=100,z=6050,distance=..1000]
execute if score #rg_ocean_waste switch.data matches 911.. run data remove storage switch:maps to_regenerate.ocean_waste

execute if score #rg_ocean_waste switch.data matches 911.. in minecraft:overworld run forceload remove 8000 6000 8009 6100
execute if score #rg_ocean_waste switch.data matches 911.. in switch:game run forceload remove 8000 6000 8009 6100
execute if score #rg_ocean_waste switch.data matches 911.. in minecraft:overworld run forceload remove 8010 6000 8019 6100
execute if score #rg_ocean_waste switch.data matches 911.. in switch:game run forceload remove 8010 6000 8019 6100
execute if score #rg_ocean_waste switch.data matches 911.. in minecraft:overworld run forceload remove 8020 6000 8029 6100
execute if score #rg_ocean_waste switch.data matches 911.. in switch:game run forceload remove 8020 6000 8029 6100
execute if score #rg_ocean_waste switch.data matches 911.. in minecraft:overworld run forceload remove 8030 6000 8039 6100
execute if score #rg_ocean_waste switch.data matches 911.. in switch:game run forceload remove 8030 6000 8039 6100
execute if score #rg_ocean_waste switch.data matches 911.. in minecraft:overworld run forceload remove 8040 6000 8049 6100
execute if score #rg_ocean_waste switch.data matches 911.. in switch:game run forceload remove 8040 6000 8049 6100
execute if score #rg_ocean_waste switch.data matches 911.. in minecraft:overworld run forceload remove 8050 6000 8059 6100
execute if score #rg_ocean_waste switch.data matches 911.. in switch:game run forceload remove 8050 6000 8059 6100
execute if score #rg_ocean_waste switch.data matches 911.. in minecraft:overworld run forceload remove 8060 6000 8069 6100
execute if score #rg_ocean_waste switch.data matches 911.. in switch:game run forceload remove 8060 6000 8069 6100
execute if score #rg_ocean_waste switch.data matches 911.. in minecraft:overworld run forceload remove 8070 6000 8079 6100
execute if score #rg_ocean_waste switch.data matches 911.. in switch:game run forceload remove 8070 6000 8079 6100
execute if score #rg_ocean_waste switch.data matches 911.. in minecraft:overworld run forceload remove 8080 6000 8089 6100
execute if score #rg_ocean_waste switch.data matches 911.. in switch:game run forceload remove 8080 6000 8089 6100
execute if score #rg_ocean_waste switch.data matches 911.. in minecraft:overworld run forceload remove 8090 6000 8100 6100
execute if score #rg_ocean_waste switch.data matches 911.. in switch:game run forceload remove 8090 6000 8100 6100

execute if score #rg_ocean_waste switch.data matches 911.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Ocean Waste","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"45","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_ocean_waste switch.data matches 911.. run function switch:engine/log_message/apply {message:"Map `Ocean Waste` just regenerated!"}

execute if score #rg_ocean_waste switch.data matches 911.. run scoreboard players reset #rg_ocean_waste switch.data
execute if score #rg_ocean_waste switch.data matches 1.. run schedule function switch:maps/survival/ocean_waste/regenerate 1t

