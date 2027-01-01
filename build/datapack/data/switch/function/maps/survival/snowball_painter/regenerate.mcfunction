
#> switch:maps/survival/snowball_painter/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/snowball_painter/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_snowball_painter switch.data 1
execute if score #rg_snowball_painter switch.data matches 1 run data modify storage switch:maps to_regenerate.snowball_painter set value 2b
execute if score #rg_snowball_painter switch.data matches 1 in minecraft:overworld run forceload add 8000 -10000 8008 -9958
execute if score #rg_snowball_painter switch.data matches 1 in switch:game run forceload add 8000 -10000 8008 -9958
execute if score #rg_snowball_painter switch.data matches 1 in minecraft:overworld run forceload add 8009 -10000 8016 -9958
execute if score #rg_snowball_painter switch.data matches 1 in switch:game run forceload add 8009 -10000 8016 -9958
execute if score #rg_snowball_painter switch.data matches 1 in minecraft:overworld run forceload add 8017 -10000 8025 -9958
execute if score #rg_snowball_painter switch.data matches 1 in switch:game run forceload add 8017 -10000 8025 -9958
execute if score #rg_snowball_painter switch.data matches 1 in minecraft:overworld run forceload add 8026 -10000 8033 -9958
execute if score #rg_snowball_painter switch.data matches 1 in switch:game run forceload add 8026 -10000 8033 -9958
execute if score #rg_snowball_painter switch.data matches 1 in minecraft:overworld run forceload add 8034 -10000 8043 -9958
execute if score #rg_snowball_painter switch.data matches 1 in switch:game run forceload add 8034 -10000 8043 -9958

execute if score #rg_snowball_painter switch.data matches 1 run scoreboard players set #rg_snowball_painter_y switch.data 100
execute if score #rg_snowball_painter switch.data matches 1 run scoreboard players set #rg_snowball_painter_mod switch.data 0
execute if score #rg_snowball_painter switch.data matches ..170 summon marker run function switch:maps/survival/snowball_painter/regeneration_on_marker

execute if score #rg_snowball_painter switch.data matches 171.. in switch:game run kill @e[type=item,x=8021,y=100,z=-9979,distance=..1000]
execute if score #rg_snowball_painter switch.data matches 171.. run data remove storage switch:maps to_regenerate.snowball_painter

execute if score #rg_snowball_painter switch.data matches 171.. in minecraft:overworld run forceload remove 8000 -10000 8008 -9958
execute if score #rg_snowball_painter switch.data matches 171.. in switch:game run forceload remove 8000 -10000 8008 -9958
execute if score #rg_snowball_painter switch.data matches 171.. in minecraft:overworld run forceload remove 8009 -10000 8016 -9958
execute if score #rg_snowball_painter switch.data matches 171.. in switch:game run forceload remove 8009 -10000 8016 -9958
execute if score #rg_snowball_painter switch.data matches 171.. in minecraft:overworld run forceload remove 8017 -10000 8025 -9958
execute if score #rg_snowball_painter switch.data matches 171.. in switch:game run forceload remove 8017 -10000 8025 -9958
execute if score #rg_snowball_painter switch.data matches 171.. in minecraft:overworld run forceload remove 8026 -10000 8033 -9958
execute if score #rg_snowball_painter switch.data matches 171.. in switch:game run forceload remove 8026 -10000 8033 -9958
execute if score #rg_snowball_painter switch.data matches 171.. in minecraft:overworld run forceload remove 8034 -10000 8043 -9958
execute if score #rg_snowball_painter switch.data matches 171.. in switch:game run forceload remove 8034 -10000 8043 -9958

execute if score #rg_snowball_painter switch.data matches 171.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Snowball Painter","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"8","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_snowball_painter switch.data matches 171.. run function switch:engine/log_message/apply {message:"Map `Snowball Painter` just regenerated!"}

execute if score #rg_snowball_painter switch.data matches 171.. run scoreboard players reset #rg_snowball_painter switch.data
execute if score #rg_snowball_painter switch.data matches 1.. run schedule function switch:maps/survival/snowball_painter/regenerate 1t

