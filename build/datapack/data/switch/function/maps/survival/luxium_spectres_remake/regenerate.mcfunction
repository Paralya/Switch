
#> switch:maps/survival/luxium_spectres_remake/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/luxium_spectres_remake/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_luxium_spectres_remake switch.data 1
execute if score #rg_luxium_spectres_remake switch.data matches 1 run data modify storage switch:maps to_regenerate.luxium_spectres_remake set value 2b
execute if score #rg_luxium_spectres_remake switch.data matches 1 in minecraft:overworld run forceload add -10000 4000 -9991 4106
execute if score #rg_luxium_spectres_remake switch.data matches 1 in switch:game run forceload add -10000 4000 -9991 4106
execute if score #rg_luxium_spectres_remake switch.data matches 1 in minecraft:overworld run forceload add -9990 4000 -9982 4106
execute if score #rg_luxium_spectres_remake switch.data matches 1 in switch:game run forceload add -9990 4000 -9982 4106
execute if score #rg_luxium_spectres_remake switch.data matches 1 in minecraft:overworld run forceload add -9981 4000 -9972 4106
execute if score #rg_luxium_spectres_remake switch.data matches 1 in switch:game run forceload add -9981 4000 -9972 4106
execute if score #rg_luxium_spectres_remake switch.data matches 1 in minecraft:overworld run forceload add -9971 4000 -9962 4106
execute if score #rg_luxium_spectres_remake switch.data matches 1 in switch:game run forceload add -9971 4000 -9962 4106
execute if score #rg_luxium_spectres_remake switch.data matches 1 in minecraft:overworld run forceload add -9961 4000 -9953 4106
execute if score #rg_luxium_spectres_remake switch.data matches 1 in switch:game run forceload add -9961 4000 -9953 4106
execute if score #rg_luxium_spectres_remake switch.data matches 1 in minecraft:overworld run forceload add -9952 4000 -9943 4106
execute if score #rg_luxium_spectres_remake switch.data matches 1 in switch:game run forceload add -9952 4000 -9943 4106
execute if score #rg_luxium_spectres_remake switch.data matches 1 in minecraft:overworld run forceload add -9942 4000 -9934 4106
execute if score #rg_luxium_spectres_remake switch.data matches 1 in switch:game run forceload add -9942 4000 -9934 4106
execute if score #rg_luxium_spectres_remake switch.data matches 1 in minecraft:overworld run forceload add -9933 4000 -9924 4106
execute if score #rg_luxium_spectres_remake switch.data matches 1 in switch:game run forceload add -9933 4000 -9924 4106
execute if score #rg_luxium_spectres_remake switch.data matches 1 in minecraft:overworld run forceload add -9923 4000 -9914 4106
execute if score #rg_luxium_spectres_remake switch.data matches 1 in switch:game run forceload add -9923 4000 -9914 4106
execute if score #rg_luxium_spectres_remake switch.data matches 1 in minecraft:overworld run forceload add -9913 4000 -9905 4106
execute if score #rg_luxium_spectres_remake switch.data matches 1 in switch:game run forceload add -9913 4000 -9905 4106
execute if score #rg_luxium_spectres_remake switch.data matches 1 in minecraft:overworld run forceload add -9904 4000 -9894 4106
execute if score #rg_luxium_spectres_remake switch.data matches 1 in switch:game run forceload add -9904 4000 -9894 4106

execute if score #rg_luxium_spectres_remake switch.data matches 1 run scoreboard players set #rg_luxium_spectres_remake_y switch.data 100
execute if score #rg_luxium_spectres_remake switch.data matches 1 run scoreboard players set #rg_luxium_spectres_remake_mod switch.data 0
execute if score #rg_luxium_spectres_remake switch.data matches ..913 summon marker run function switch:maps/survival/luxium_spectres_remake/regeneration_on_marker

execute if score #rg_luxium_spectres_remake switch.data matches 914.. in switch:game run kill @e[type=item,x=-9947,y=100,z=4053,distance=..1000]
execute if score #rg_luxium_spectres_remake switch.data matches 914.. run data remove storage switch:maps to_regenerate.luxium_spectres_remake

execute if score #rg_luxium_spectres_remake switch.data matches 914.. in minecraft:overworld run forceload remove -10000 4000 -9991 4106
execute if score #rg_luxium_spectres_remake switch.data matches 914.. in switch:game run forceload remove -10000 4000 -9991 4106
execute if score #rg_luxium_spectres_remake switch.data matches 914.. in minecraft:overworld run forceload remove -9990 4000 -9982 4106
execute if score #rg_luxium_spectres_remake switch.data matches 914.. in switch:game run forceload remove -9990 4000 -9982 4106
execute if score #rg_luxium_spectres_remake switch.data matches 914.. in minecraft:overworld run forceload remove -9981 4000 -9972 4106
execute if score #rg_luxium_spectres_remake switch.data matches 914.. in switch:game run forceload remove -9981 4000 -9972 4106
execute if score #rg_luxium_spectres_remake switch.data matches 914.. in minecraft:overworld run forceload remove -9971 4000 -9962 4106
execute if score #rg_luxium_spectres_remake switch.data matches 914.. in switch:game run forceload remove -9971 4000 -9962 4106
execute if score #rg_luxium_spectres_remake switch.data matches 914.. in minecraft:overworld run forceload remove -9961 4000 -9953 4106
execute if score #rg_luxium_spectres_remake switch.data matches 914.. in switch:game run forceload remove -9961 4000 -9953 4106
execute if score #rg_luxium_spectres_remake switch.data matches 914.. in minecraft:overworld run forceload remove -9952 4000 -9943 4106
execute if score #rg_luxium_spectres_remake switch.data matches 914.. in switch:game run forceload remove -9952 4000 -9943 4106
execute if score #rg_luxium_spectres_remake switch.data matches 914.. in minecraft:overworld run forceload remove -9942 4000 -9934 4106
execute if score #rg_luxium_spectres_remake switch.data matches 914.. in switch:game run forceload remove -9942 4000 -9934 4106
execute if score #rg_luxium_spectres_remake switch.data matches 914.. in minecraft:overworld run forceload remove -9933 4000 -9924 4106
execute if score #rg_luxium_spectres_remake switch.data matches 914.. in switch:game run forceload remove -9933 4000 -9924 4106
execute if score #rg_luxium_spectres_remake switch.data matches 914.. in minecraft:overworld run forceload remove -9923 4000 -9914 4106
execute if score #rg_luxium_spectres_remake switch.data matches 914.. in switch:game run forceload remove -9923 4000 -9914 4106
execute if score #rg_luxium_spectres_remake switch.data matches 914.. in minecraft:overworld run forceload remove -9913 4000 -9905 4106
execute if score #rg_luxium_spectres_remake switch.data matches 914.. in switch:game run forceload remove -9913 4000 -9905 4106
execute if score #rg_luxium_spectres_remake switch.data matches 914.. in minecraft:overworld run forceload remove -9904 4000 -9894 4106
execute if score #rg_luxium_spectres_remake switch.data matches 914.. in switch:game run forceload remove -9904 4000 -9894 4106

execute if score #rg_luxium_spectres_remake switch.data matches 914.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Luxium Spectres Remake","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"45","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_luxium_spectres_remake switch.data matches 914.. run function switch:engine/log_message/apply {message:"Map `Luxium Spectres Remake` just regenerated!"}

execute if score #rg_luxium_spectres_remake switch.data matches 914.. run scoreboard players reset #rg_luxium_spectres_remake switch.data
execute if score #rg_luxium_spectres_remake switch.data matches 1.. run schedule function switch:maps/survival/luxium_spectres_remake/regenerate 1t

