
#> switch:maps/survival/stardust_spawn/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/stardust_spawn/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_stardust_spawn switch.data 1
execute if score #rg_stardust_spawn switch.data matches 1 run data modify storage switch:maps to_regenerate.stardust_spawn set value 2b
execute if score #rg_stardust_spawn switch.data matches 1 in minecraft:overworld run forceload add -10000 -10000 -9992 -9880
execute if score #rg_stardust_spawn switch.data matches 1 in switch:game run forceload add -10000 -10000 -9992 -9880
execute if score #rg_stardust_spawn switch.data matches 1 in minecraft:overworld run forceload add -9991 -10000 -9983 -9880
execute if score #rg_stardust_spawn switch.data matches 1 in switch:game run forceload add -9991 -10000 -9983 -9880
execute if score #rg_stardust_spawn switch.data matches 1 in minecraft:overworld run forceload add -9982 -10000 -9973 -9880
execute if score #rg_stardust_spawn switch.data matches 1 in switch:game run forceload add -9982 -10000 -9973 -9880
execute if score #rg_stardust_spawn switch.data matches 1 in minecraft:overworld run forceload add -9972 -10000 -9964 -9880
execute if score #rg_stardust_spawn switch.data matches 1 in switch:game run forceload add -9972 -10000 -9964 -9880
execute if score #rg_stardust_spawn switch.data matches 1 in minecraft:overworld run forceload add -9963 -10000 -9955 -9880
execute if score #rg_stardust_spawn switch.data matches 1 in switch:game run forceload add -9963 -10000 -9955 -9880
execute if score #rg_stardust_spawn switch.data matches 1 in minecraft:overworld run forceload add -9954 -10000 -9946 -9880
execute if score #rg_stardust_spawn switch.data matches 1 in switch:game run forceload add -9954 -10000 -9946 -9880
execute if score #rg_stardust_spawn switch.data matches 1 in minecraft:overworld run forceload add -9945 -10000 -9936 -9880
execute if score #rg_stardust_spawn switch.data matches 1 in switch:game run forceload add -9945 -10000 -9936 -9880
execute if score #rg_stardust_spawn switch.data matches 1 in minecraft:overworld run forceload add -9935 -10000 -9927 -9880
execute if score #rg_stardust_spawn switch.data matches 1 in switch:game run forceload add -9935 -10000 -9927 -9880
execute if score #rg_stardust_spawn switch.data matches 1 in minecraft:overworld run forceload add -9926 -10000 -9918 -9880
execute if score #rg_stardust_spawn switch.data matches 1 in switch:game run forceload add -9926 -10000 -9918 -9880
execute if score #rg_stardust_spawn switch.data matches 1 in minecraft:overworld run forceload add -9917 -10000 -9909 -9880
execute if score #rg_stardust_spawn switch.data matches 1 in switch:game run forceload add -9917 -10000 -9909 -9880
execute if score #rg_stardust_spawn switch.data matches 1 in minecraft:overworld run forceload add -9908 -10000 -9899 -9880
execute if score #rg_stardust_spawn switch.data matches 1 in switch:game run forceload add -9908 -10000 -9899 -9880
execute if score #rg_stardust_spawn switch.data matches 1 in minecraft:overworld run forceload add -9898 -10000 -9890 -9880
execute if score #rg_stardust_spawn switch.data matches 1 in switch:game run forceload add -9898 -10000 -9890 -9880
execute if score #rg_stardust_spawn switch.data matches 1 in minecraft:overworld run forceload add -9889 -10000 -9880 -9880
execute if score #rg_stardust_spawn switch.data matches 1 in switch:game run forceload add -9889 -10000 -9880 -9880

execute if score #rg_stardust_spawn switch.data matches 1 run scoreboard players set #rg_stardust_spawn_y switch.data 100
execute if score #rg_stardust_spawn switch.data matches 1 run scoreboard players set #rg_stardust_spawn_mod switch.data 0
execute if score #rg_stardust_spawn switch.data matches ..1183 summon marker run function switch:maps/survival/stardust_spawn/regeneration_on_marker

execute if score #rg_stardust_spawn switch.data matches 1184.. in switch:game run kill @e[type=item,x=-9940,y=100,z=-9940,distance=..1000]
execute if score #rg_stardust_spawn switch.data matches 1184.. run data remove storage switch:maps to_regenerate.stardust_spawn

execute if score #rg_stardust_spawn switch.data matches 1184.. in minecraft:overworld run forceload remove -10000 -10000 -9992 -9880
execute if score #rg_stardust_spawn switch.data matches 1184.. in switch:game run forceload remove -10000 -10000 -9992 -9880
execute if score #rg_stardust_spawn switch.data matches 1184.. in minecraft:overworld run forceload remove -9991 -10000 -9983 -9880
execute if score #rg_stardust_spawn switch.data matches 1184.. in switch:game run forceload remove -9991 -10000 -9983 -9880
execute if score #rg_stardust_spawn switch.data matches 1184.. in minecraft:overworld run forceload remove -9982 -10000 -9973 -9880
execute if score #rg_stardust_spawn switch.data matches 1184.. in switch:game run forceload remove -9982 -10000 -9973 -9880
execute if score #rg_stardust_spawn switch.data matches 1184.. in minecraft:overworld run forceload remove -9972 -10000 -9964 -9880
execute if score #rg_stardust_spawn switch.data matches 1184.. in switch:game run forceload remove -9972 -10000 -9964 -9880
execute if score #rg_stardust_spawn switch.data matches 1184.. in minecraft:overworld run forceload remove -9963 -10000 -9955 -9880
execute if score #rg_stardust_spawn switch.data matches 1184.. in switch:game run forceload remove -9963 -10000 -9955 -9880
execute if score #rg_stardust_spawn switch.data matches 1184.. in minecraft:overworld run forceload remove -9954 -10000 -9946 -9880
execute if score #rg_stardust_spawn switch.data matches 1184.. in switch:game run forceload remove -9954 -10000 -9946 -9880
execute if score #rg_stardust_spawn switch.data matches 1184.. in minecraft:overworld run forceload remove -9945 -10000 -9936 -9880
execute if score #rg_stardust_spawn switch.data matches 1184.. in switch:game run forceload remove -9945 -10000 -9936 -9880
execute if score #rg_stardust_spawn switch.data matches 1184.. in minecraft:overworld run forceload remove -9935 -10000 -9927 -9880
execute if score #rg_stardust_spawn switch.data matches 1184.. in switch:game run forceload remove -9935 -10000 -9927 -9880
execute if score #rg_stardust_spawn switch.data matches 1184.. in minecraft:overworld run forceload remove -9926 -10000 -9918 -9880
execute if score #rg_stardust_spawn switch.data matches 1184.. in switch:game run forceload remove -9926 -10000 -9918 -9880
execute if score #rg_stardust_spawn switch.data matches 1184.. in minecraft:overworld run forceload remove -9917 -10000 -9909 -9880
execute if score #rg_stardust_spawn switch.data matches 1184.. in switch:game run forceload remove -9917 -10000 -9909 -9880
execute if score #rg_stardust_spawn switch.data matches 1184.. in minecraft:overworld run forceload remove -9908 -10000 -9899 -9880
execute if score #rg_stardust_spawn switch.data matches 1184.. in switch:game run forceload remove -9908 -10000 -9899 -9880
execute if score #rg_stardust_spawn switch.data matches 1184.. in minecraft:overworld run forceload remove -9898 -10000 -9890 -9880
execute if score #rg_stardust_spawn switch.data matches 1184.. in switch:game run forceload remove -9898 -10000 -9890 -9880
execute if score #rg_stardust_spawn switch.data matches 1184.. in minecraft:overworld run forceload remove -9889 -10000 -9880 -9880
execute if score #rg_stardust_spawn switch.data matches 1184.. in switch:game run forceload remove -9889 -10000 -9880 -9880

execute if score #rg_stardust_spawn switch.data matches 1184.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Stardust Spawn","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"59","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_stardust_spawn switch.data matches 1184.. run function switch:engine/log_message/apply {message:"Map `Stardust Spawn` just regenerated!"}

execute if score #rg_stardust_spawn switch.data matches 1184.. run scoreboard players reset #rg_stardust_spawn switch.data
execute if score #rg_stardust_spawn switch.data matches 1.. run schedule function switch:maps/survival/stardust_spawn/regenerate 1t

