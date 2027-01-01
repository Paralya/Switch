
#> switch:maps/survival/spleef_1/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/spleef_1/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_spleef_1 switch.data 1
execute if score #rg_spleef_1 switch.data matches 1 run data modify storage switch:maps to_regenerate.spleef_1 set value 2b
execute if score #rg_spleef_1 switch.data matches 1 in minecraft:overworld run forceload add 2000 -6000 2009 -5920
execute if score #rg_spleef_1 switch.data matches 1 in switch:game run forceload add 2000 -6000 2009 -5920
execute if score #rg_spleef_1 switch.data matches 1 in minecraft:overworld run forceload add 2010 -6000 2019 -5920
execute if score #rg_spleef_1 switch.data matches 1 in switch:game run forceload add 2010 -6000 2019 -5920
execute if score #rg_spleef_1 switch.data matches 1 in minecraft:overworld run forceload add 2020 -6000 2029 -5920
execute if score #rg_spleef_1 switch.data matches 1 in switch:game run forceload add 2020 -6000 2029 -5920
execute if score #rg_spleef_1 switch.data matches 1 in minecraft:overworld run forceload add 2030 -6000 2039 -5920
execute if score #rg_spleef_1 switch.data matches 1 in switch:game run forceload add 2030 -6000 2039 -5920
execute if score #rg_spleef_1 switch.data matches 1 in minecraft:overworld run forceload add 2040 -6000 2049 -5920
execute if score #rg_spleef_1 switch.data matches 1 in switch:game run forceload add 2040 -6000 2049 -5920
execute if score #rg_spleef_1 switch.data matches 1 in minecraft:overworld run forceload add 2050 -6000 2059 -5920
execute if score #rg_spleef_1 switch.data matches 1 in switch:game run forceload add 2050 -6000 2059 -5920
execute if score #rg_spleef_1 switch.data matches 1 in minecraft:overworld run forceload add 2060 -6000 2069 -5920
execute if score #rg_spleef_1 switch.data matches 1 in switch:game run forceload add 2060 -6000 2069 -5920
execute if score #rg_spleef_1 switch.data matches 1 in minecraft:overworld run forceload add 2070 -6000 2080 -5920
execute if score #rg_spleef_1 switch.data matches 1 in switch:game run forceload add 2070 -6000 2080 -5920

execute if score #rg_spleef_1 switch.data matches 1 run scoreboard players set #rg_spleef_1_y switch.data 61
execute if score #rg_spleef_1 switch.data matches 1 run scoreboard players set #rg_spleef_1_mod switch.data 0
execute if score #rg_spleef_1 switch.data matches ..224 summon marker run function switch:maps/survival/spleef_1/regeneration_on_marker

execute if score #rg_spleef_1 switch.data matches 225.. in switch:game run kill @e[type=item,x=2040,y=61,z=-5960,distance=..1000]
execute if score #rg_spleef_1 switch.data matches 225.. run data remove storage switch:maps to_regenerate.spleef_1

execute if score #rg_spleef_1 switch.data matches 225.. in minecraft:overworld run forceload remove 2000 -6000 2009 -5920
execute if score #rg_spleef_1 switch.data matches 225.. in switch:game run forceload remove 2000 -6000 2009 -5920
execute if score #rg_spleef_1 switch.data matches 225.. in minecraft:overworld run forceload remove 2010 -6000 2019 -5920
execute if score #rg_spleef_1 switch.data matches 225.. in switch:game run forceload remove 2010 -6000 2019 -5920
execute if score #rg_spleef_1 switch.data matches 225.. in minecraft:overworld run forceload remove 2020 -6000 2029 -5920
execute if score #rg_spleef_1 switch.data matches 225.. in switch:game run forceload remove 2020 -6000 2029 -5920
execute if score #rg_spleef_1 switch.data matches 225.. in minecraft:overworld run forceload remove 2030 -6000 2039 -5920
execute if score #rg_spleef_1 switch.data matches 225.. in switch:game run forceload remove 2030 -6000 2039 -5920
execute if score #rg_spleef_1 switch.data matches 225.. in minecraft:overworld run forceload remove 2040 -6000 2049 -5920
execute if score #rg_spleef_1 switch.data matches 225.. in switch:game run forceload remove 2040 -6000 2049 -5920
execute if score #rg_spleef_1 switch.data matches 225.. in minecraft:overworld run forceload remove 2050 -6000 2059 -5920
execute if score #rg_spleef_1 switch.data matches 225.. in switch:game run forceload remove 2050 -6000 2059 -5920
execute if score #rg_spleef_1 switch.data matches 225.. in minecraft:overworld run forceload remove 2060 -6000 2069 -5920
execute if score #rg_spleef_1 switch.data matches 225.. in switch:game run forceload remove 2060 -6000 2069 -5920
execute if score #rg_spleef_1 switch.data matches 225.. in minecraft:overworld run forceload remove 2070 -6000 2080 -5920
execute if score #rg_spleef_1 switch.data matches 225.. in switch:game run forceload remove 2070 -6000 2080 -5920
execute if score #rg_spleef_1 switch.data matches 225.. run function switch:welcome/settle/spleef_1

execute if score #rg_spleef_1 switch.data matches 225.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Spleef 1","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"11","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_spleef_1 switch.data matches 225.. run function switch:engine/log_message/apply {message:"Map `Spleef 1` just regenerated!"}

execute if score #rg_spleef_1 switch.data matches 225.. run scoreboard players reset #rg_spleef_1 switch.data
execute if score #rg_spleef_1 switch.data matches 1.. run schedule function switch:maps/survival/spleef_1/regenerate 1t

