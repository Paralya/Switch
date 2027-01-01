
#> switch:maps/survival/rainbow_road/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/rainbow_road/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_rainbow_road switch.data 1
execute if score #rg_rainbow_road switch.data matches 1 run data modify storage switch:maps to_regenerate.rainbow_road set value 2b
execute if score #rg_rainbow_road switch.data matches 1 in minecraft:overworld run forceload add -6000 -6000 -5992 -5863
execute if score #rg_rainbow_road switch.data matches 1 in switch:game run forceload add -6000 -6000 -5992 -5863
execute if score #rg_rainbow_road switch.data matches 1 in minecraft:overworld run forceload add -5991 -6000 -5984 -5863
execute if score #rg_rainbow_road switch.data matches 1 in switch:game run forceload add -5991 -6000 -5984 -5863
execute if score #rg_rainbow_road switch.data matches 1 in minecraft:overworld run forceload add -5983 -6000 -5975 -5863
execute if score #rg_rainbow_road switch.data matches 1 in switch:game run forceload add -5983 -6000 -5975 -5863
execute if score #rg_rainbow_road switch.data matches 1 in minecraft:overworld run forceload add -5974 -6000 -5966 -5863
execute if score #rg_rainbow_road switch.data matches 1 in switch:game run forceload add -5974 -6000 -5966 -5863
execute if score #rg_rainbow_road switch.data matches 1 in minecraft:overworld run forceload add -5965 -6000 -5957 -5863
execute if score #rg_rainbow_road switch.data matches 1 in switch:game run forceload add -5965 -6000 -5957 -5863
execute if score #rg_rainbow_road switch.data matches 1 in minecraft:overworld run forceload add -5956 -6000 -5949 -5863
execute if score #rg_rainbow_road switch.data matches 1 in switch:game run forceload add -5956 -6000 -5949 -5863
execute if score #rg_rainbow_road switch.data matches 1 in minecraft:overworld run forceload add -5948 -6000 -5940 -5863
execute if score #rg_rainbow_road switch.data matches 1 in switch:game run forceload add -5948 -6000 -5940 -5863
execute if score #rg_rainbow_road switch.data matches 1 in minecraft:overworld run forceload add -5939 -6000 -5931 -5863
execute if score #rg_rainbow_road switch.data matches 1 in switch:game run forceload add -5939 -6000 -5931 -5863
execute if score #rg_rainbow_road switch.data matches 1 in minecraft:overworld run forceload add -5930 -6000 -5923 -5863
execute if score #rg_rainbow_road switch.data matches 1 in switch:game run forceload add -5930 -6000 -5923 -5863
execute if score #rg_rainbow_road switch.data matches 1 in minecraft:overworld run forceload add -5922 -6000 -5914 -5863
execute if score #rg_rainbow_road switch.data matches 1 in switch:game run forceload add -5922 -6000 -5914 -5863
execute if score #rg_rainbow_road switch.data matches 1 in minecraft:overworld run forceload add -5913 -6000 -5905 -5863
execute if score #rg_rainbow_road switch.data matches 1 in switch:game run forceload add -5913 -6000 -5905 -5863
execute if score #rg_rainbow_road switch.data matches 1 in minecraft:overworld run forceload add -5904 -6000 -5896 -5863
execute if score #rg_rainbow_road switch.data matches 1 in switch:game run forceload add -5904 -6000 -5896 -5863
execute if score #rg_rainbow_road switch.data matches 1 in minecraft:overworld run forceload add -5895 -6000 -5888 -5863
execute if score #rg_rainbow_road switch.data matches 1 in switch:game run forceload add -5895 -6000 -5888 -5863
execute if score #rg_rainbow_road switch.data matches 1 in minecraft:overworld run forceload add -5887 -6000 -5878 -5863
execute if score #rg_rainbow_road switch.data matches 1 in switch:game run forceload add -5887 -6000 -5878 -5863

execute if score #rg_rainbow_road switch.data matches 1 run scoreboard players set #rg_rainbow_road_y switch.data 100
execute if score #rg_rainbow_road switch.data matches 1 run scoreboard players set #rg_rainbow_road_mod switch.data 0
execute if score #rg_rainbow_road switch.data matches ..938 summon marker run function switch:maps/survival/rainbow_road/regeneration_on_marker

execute if score #rg_rainbow_road switch.data matches 939.. in switch:game run kill @e[type=item,x=-5939,y=100,z=-5931,distance=..1000]
execute if score #rg_rainbow_road switch.data matches 939.. run data remove storage switch:maps to_regenerate.rainbow_road

execute if score #rg_rainbow_road switch.data matches 939.. in minecraft:overworld run forceload remove -6000 -6000 -5992 -5863
execute if score #rg_rainbow_road switch.data matches 939.. in switch:game run forceload remove -6000 -6000 -5992 -5863
execute if score #rg_rainbow_road switch.data matches 939.. in minecraft:overworld run forceload remove -5991 -6000 -5984 -5863
execute if score #rg_rainbow_road switch.data matches 939.. in switch:game run forceload remove -5991 -6000 -5984 -5863
execute if score #rg_rainbow_road switch.data matches 939.. in minecraft:overworld run forceload remove -5983 -6000 -5975 -5863
execute if score #rg_rainbow_road switch.data matches 939.. in switch:game run forceload remove -5983 -6000 -5975 -5863
execute if score #rg_rainbow_road switch.data matches 939.. in minecraft:overworld run forceload remove -5974 -6000 -5966 -5863
execute if score #rg_rainbow_road switch.data matches 939.. in switch:game run forceload remove -5974 -6000 -5966 -5863
execute if score #rg_rainbow_road switch.data matches 939.. in minecraft:overworld run forceload remove -5965 -6000 -5957 -5863
execute if score #rg_rainbow_road switch.data matches 939.. in switch:game run forceload remove -5965 -6000 -5957 -5863
execute if score #rg_rainbow_road switch.data matches 939.. in minecraft:overworld run forceload remove -5956 -6000 -5949 -5863
execute if score #rg_rainbow_road switch.data matches 939.. in switch:game run forceload remove -5956 -6000 -5949 -5863
execute if score #rg_rainbow_road switch.data matches 939.. in minecraft:overworld run forceload remove -5948 -6000 -5940 -5863
execute if score #rg_rainbow_road switch.data matches 939.. in switch:game run forceload remove -5948 -6000 -5940 -5863
execute if score #rg_rainbow_road switch.data matches 939.. in minecraft:overworld run forceload remove -5939 -6000 -5931 -5863
execute if score #rg_rainbow_road switch.data matches 939.. in switch:game run forceload remove -5939 -6000 -5931 -5863
execute if score #rg_rainbow_road switch.data matches 939.. in minecraft:overworld run forceload remove -5930 -6000 -5923 -5863
execute if score #rg_rainbow_road switch.data matches 939.. in switch:game run forceload remove -5930 -6000 -5923 -5863
execute if score #rg_rainbow_road switch.data matches 939.. in minecraft:overworld run forceload remove -5922 -6000 -5914 -5863
execute if score #rg_rainbow_road switch.data matches 939.. in switch:game run forceload remove -5922 -6000 -5914 -5863
execute if score #rg_rainbow_road switch.data matches 939.. in minecraft:overworld run forceload remove -5913 -6000 -5905 -5863
execute if score #rg_rainbow_road switch.data matches 939.. in switch:game run forceload remove -5913 -6000 -5905 -5863
execute if score #rg_rainbow_road switch.data matches 939.. in minecraft:overworld run forceload remove -5904 -6000 -5896 -5863
execute if score #rg_rainbow_road switch.data matches 939.. in switch:game run forceload remove -5904 -6000 -5896 -5863
execute if score #rg_rainbow_road switch.data matches 939.. in minecraft:overworld run forceload remove -5895 -6000 -5888 -5863
execute if score #rg_rainbow_road switch.data matches 939.. in switch:game run forceload remove -5895 -6000 -5888 -5863
execute if score #rg_rainbow_road switch.data matches 939.. in minecraft:overworld run forceload remove -5887 -6000 -5878 -5863
execute if score #rg_rainbow_road switch.data matches 939.. in switch:game run forceload remove -5887 -6000 -5878 -5863

execute if score #rg_rainbow_road switch.data matches 939.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Rainbow Road","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"46","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_rainbow_road switch.data matches 939.. run function switch:engine/log_message/apply {message:"Map `Rainbow Road` just regenerated!"}

execute if score #rg_rainbow_road switch.data matches 939.. run scoreboard players reset #rg_rainbow_road switch.data
execute if score #rg_rainbow_road switch.data matches 1.. run schedule function switch:maps/survival/rainbow_road/regenerate 1t

