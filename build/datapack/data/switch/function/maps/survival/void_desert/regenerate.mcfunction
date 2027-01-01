
#> switch:maps/survival/void_desert/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/void_desert/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_void_desert switch.data 1
execute if score #rg_void_desert switch.data matches 1 run data modify storage switch:maps to_regenerate.void_desert set value 2b
execute if score #rg_void_desert switch.data matches 1 in minecraft:overworld run forceload add 2000 8000 2009 8100
execute if score #rg_void_desert switch.data matches 1 in switch:game run forceload add 2000 8000 2009 8100
execute if score #rg_void_desert switch.data matches 1 in minecraft:overworld run forceload add 2010 8000 2019 8100
execute if score #rg_void_desert switch.data matches 1 in switch:game run forceload add 2010 8000 2019 8100
execute if score #rg_void_desert switch.data matches 1 in minecraft:overworld run forceload add 2020 8000 2029 8100
execute if score #rg_void_desert switch.data matches 1 in switch:game run forceload add 2020 8000 2029 8100
execute if score #rg_void_desert switch.data matches 1 in minecraft:overworld run forceload add 2030 8000 2039 8100
execute if score #rg_void_desert switch.data matches 1 in switch:game run forceload add 2030 8000 2039 8100
execute if score #rg_void_desert switch.data matches 1 in minecraft:overworld run forceload add 2040 8000 2049 8100
execute if score #rg_void_desert switch.data matches 1 in switch:game run forceload add 2040 8000 2049 8100
execute if score #rg_void_desert switch.data matches 1 in minecraft:overworld run forceload add 2050 8000 2059 8100
execute if score #rg_void_desert switch.data matches 1 in switch:game run forceload add 2050 8000 2059 8100
execute if score #rg_void_desert switch.data matches 1 in minecraft:overworld run forceload add 2060 8000 2069 8100
execute if score #rg_void_desert switch.data matches 1 in switch:game run forceload add 2060 8000 2069 8100
execute if score #rg_void_desert switch.data matches 1 in minecraft:overworld run forceload add 2070 8000 2079 8100
execute if score #rg_void_desert switch.data matches 1 in switch:game run forceload add 2070 8000 2079 8100
execute if score #rg_void_desert switch.data matches 1 in minecraft:overworld run forceload add 2080 8000 2089 8100
execute if score #rg_void_desert switch.data matches 1 in switch:game run forceload add 2080 8000 2089 8100
execute if score #rg_void_desert switch.data matches 1 in minecraft:overworld run forceload add 2090 8000 2100 8100
execute if score #rg_void_desert switch.data matches 1 in switch:game run forceload add 2090 8000 2100 8100

execute if score #rg_void_desert switch.data matches 1 run scoreboard players set #rg_void_desert_y switch.data 100
execute if score #rg_void_desert switch.data matches 1 run scoreboard players set #rg_void_desert_mod switch.data 0
execute if score #rg_void_desert switch.data matches ..910 summon marker run function switch:maps/survival/void_desert/regeneration_on_marker

execute if score #rg_void_desert switch.data matches 911.. in switch:game run kill @e[type=item,x=2050,y=100,z=8050,distance=..1000]
execute if score #rg_void_desert switch.data matches 911.. run data remove storage switch:maps to_regenerate.void_desert

execute if score #rg_void_desert switch.data matches 911.. in minecraft:overworld run forceload remove 2000 8000 2009 8100
execute if score #rg_void_desert switch.data matches 911.. in switch:game run forceload remove 2000 8000 2009 8100
execute if score #rg_void_desert switch.data matches 911.. in minecraft:overworld run forceload remove 2010 8000 2019 8100
execute if score #rg_void_desert switch.data matches 911.. in switch:game run forceload remove 2010 8000 2019 8100
execute if score #rg_void_desert switch.data matches 911.. in minecraft:overworld run forceload remove 2020 8000 2029 8100
execute if score #rg_void_desert switch.data matches 911.. in switch:game run forceload remove 2020 8000 2029 8100
execute if score #rg_void_desert switch.data matches 911.. in minecraft:overworld run forceload remove 2030 8000 2039 8100
execute if score #rg_void_desert switch.data matches 911.. in switch:game run forceload remove 2030 8000 2039 8100
execute if score #rg_void_desert switch.data matches 911.. in minecraft:overworld run forceload remove 2040 8000 2049 8100
execute if score #rg_void_desert switch.data matches 911.. in switch:game run forceload remove 2040 8000 2049 8100
execute if score #rg_void_desert switch.data matches 911.. in minecraft:overworld run forceload remove 2050 8000 2059 8100
execute if score #rg_void_desert switch.data matches 911.. in switch:game run forceload remove 2050 8000 2059 8100
execute if score #rg_void_desert switch.data matches 911.. in minecraft:overworld run forceload remove 2060 8000 2069 8100
execute if score #rg_void_desert switch.data matches 911.. in switch:game run forceload remove 2060 8000 2069 8100
execute if score #rg_void_desert switch.data matches 911.. in minecraft:overworld run forceload remove 2070 8000 2079 8100
execute if score #rg_void_desert switch.data matches 911.. in switch:game run forceload remove 2070 8000 2079 8100
execute if score #rg_void_desert switch.data matches 911.. in minecraft:overworld run forceload remove 2080 8000 2089 8100
execute if score #rg_void_desert switch.data matches 911.. in switch:game run forceload remove 2080 8000 2089 8100
execute if score #rg_void_desert switch.data matches 911.. in minecraft:overworld run forceload remove 2090 8000 2100 8100
execute if score #rg_void_desert switch.data matches 911.. in switch:game run forceload remove 2090 8000 2100 8100

execute if score #rg_void_desert switch.data matches 911.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Void Desert","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"45","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_void_desert switch.data matches 911.. run function switch:engine/log_message/apply {message:"Map `Void Desert` just regenerated!"}

execute if score #rg_void_desert switch.data matches 911.. run scoreboard players reset #rg_void_desert switch.data
execute if score #rg_void_desert switch.data matches 1.. run schedule function switch:maps/survival/void_desert/regenerate 1t

