
#> switch:maps/survival/pitchout_1/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/pitchout_1/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_pitchout_1 switch.data 1
execute if score #rg_pitchout_1 switch.data matches 1 run data modify storage switch:maps to_regenerate.pitchout_1 set value 2b
execute if score #rg_pitchout_1 switch.data matches 1 in minecraft:overworld run forceload add 2000 0 2009 100
execute if score #rg_pitchout_1 switch.data matches 1 in switch:game run forceload add 2000 0 2009 100
execute if score #rg_pitchout_1 switch.data matches 1 in minecraft:overworld run forceload add 2010 0 2019 100
execute if score #rg_pitchout_1 switch.data matches 1 in switch:game run forceload add 2010 0 2019 100
execute if score #rg_pitchout_1 switch.data matches 1 in minecraft:overworld run forceload add 2020 0 2029 100
execute if score #rg_pitchout_1 switch.data matches 1 in switch:game run forceload add 2020 0 2029 100
execute if score #rg_pitchout_1 switch.data matches 1 in minecraft:overworld run forceload add 2030 0 2039 100
execute if score #rg_pitchout_1 switch.data matches 1 in switch:game run forceload add 2030 0 2039 100
execute if score #rg_pitchout_1 switch.data matches 1 in minecraft:overworld run forceload add 2040 0 2049 100
execute if score #rg_pitchout_1 switch.data matches 1 in switch:game run forceload add 2040 0 2049 100
execute if score #rg_pitchout_1 switch.data matches 1 in minecraft:overworld run forceload add 2050 0 2059 100
execute if score #rg_pitchout_1 switch.data matches 1 in switch:game run forceload add 2050 0 2059 100
execute if score #rg_pitchout_1 switch.data matches 1 in minecraft:overworld run forceload add 2060 0 2069 100
execute if score #rg_pitchout_1 switch.data matches 1 in switch:game run forceload add 2060 0 2069 100
execute if score #rg_pitchout_1 switch.data matches 1 in minecraft:overworld run forceload add 2070 0 2079 100
execute if score #rg_pitchout_1 switch.data matches 1 in switch:game run forceload add 2070 0 2079 100
execute if score #rg_pitchout_1 switch.data matches 1 in minecraft:overworld run forceload add 2080 0 2089 100
execute if score #rg_pitchout_1 switch.data matches 1 in switch:game run forceload add 2080 0 2089 100
execute if score #rg_pitchout_1 switch.data matches 1 in minecraft:overworld run forceload add 2090 0 2100 100
execute if score #rg_pitchout_1 switch.data matches 1 in switch:game run forceload add 2090 0 2100 100

execute if score #rg_pitchout_1 switch.data matches 1 run scoreboard players set #rg_pitchout_1_y switch.data 100
execute if score #rg_pitchout_1 switch.data matches 1 run scoreboard players set #rg_pitchout_1_mod switch.data 0
execute if score #rg_pitchout_1 switch.data matches ..450 summon marker run function switch:maps/survival/pitchout_1/regeneration_on_marker

execute if score #rg_pitchout_1 switch.data matches 451.. in switch:game run kill @e[type=item,x=2050,y=100,z=50,distance=..1000]
execute if score #rg_pitchout_1 switch.data matches 451.. run data remove storage switch:maps to_regenerate.pitchout_1

execute if score #rg_pitchout_1 switch.data matches 451.. in minecraft:overworld run forceload remove 2000 0 2009 100
execute if score #rg_pitchout_1 switch.data matches 451.. in switch:game run forceload remove 2000 0 2009 100
execute if score #rg_pitchout_1 switch.data matches 451.. in minecraft:overworld run forceload remove 2010 0 2019 100
execute if score #rg_pitchout_1 switch.data matches 451.. in switch:game run forceload remove 2010 0 2019 100
execute if score #rg_pitchout_1 switch.data matches 451.. in minecraft:overworld run forceload remove 2020 0 2029 100
execute if score #rg_pitchout_1 switch.data matches 451.. in switch:game run forceload remove 2020 0 2029 100
execute if score #rg_pitchout_1 switch.data matches 451.. in minecraft:overworld run forceload remove 2030 0 2039 100
execute if score #rg_pitchout_1 switch.data matches 451.. in switch:game run forceload remove 2030 0 2039 100
execute if score #rg_pitchout_1 switch.data matches 451.. in minecraft:overworld run forceload remove 2040 0 2049 100
execute if score #rg_pitchout_1 switch.data matches 451.. in switch:game run forceload remove 2040 0 2049 100
execute if score #rg_pitchout_1 switch.data matches 451.. in minecraft:overworld run forceload remove 2050 0 2059 100
execute if score #rg_pitchout_1 switch.data matches 451.. in switch:game run forceload remove 2050 0 2059 100
execute if score #rg_pitchout_1 switch.data matches 451.. in minecraft:overworld run forceload remove 2060 0 2069 100
execute if score #rg_pitchout_1 switch.data matches 451.. in switch:game run forceload remove 2060 0 2069 100
execute if score #rg_pitchout_1 switch.data matches 451.. in minecraft:overworld run forceload remove 2070 0 2079 100
execute if score #rg_pitchout_1 switch.data matches 451.. in switch:game run forceload remove 2070 0 2079 100
execute if score #rg_pitchout_1 switch.data matches 451.. in minecraft:overworld run forceload remove 2080 0 2089 100
execute if score #rg_pitchout_1 switch.data matches 451.. in switch:game run forceload remove 2080 0 2089 100
execute if score #rg_pitchout_1 switch.data matches 451.. in minecraft:overworld run forceload remove 2090 0 2100 100
execute if score #rg_pitchout_1 switch.data matches 451.. in switch:game run forceload remove 2090 0 2100 100

execute if score #rg_pitchout_1 switch.data matches 451.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Wet Wood Dome","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"22","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_pitchout_1 switch.data matches 451.. run function switch:engine/log_message/apply {message:"Map `Wet Wood Dome` just regenerated!"}

execute if score #rg_pitchout_1 switch.data matches 451.. run scoreboard players reset #rg_pitchout_1 switch.data
execute if score #rg_pitchout_1 switch.data matches 1.. run schedule function switch:maps/survival/pitchout_1/regenerate 1t

