
#> switch:maps/survival/lightium_spawn/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/lightium_spawn/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_lightium_spawn switch.data 1
execute if score #rg_lightium_spawn switch.data matches 1 run data modify storage switch:maps to_regenerate.lightium_spawn set value 2b
execute if score #rg_lightium_spawn switch.data matches 1 in minecraft:overworld run forceload add -10000 -2000 -9992 -1871
execute if score #rg_lightium_spawn switch.data matches 1 in switch:game run forceload add -10000 -2000 -9992 -1871
execute if score #rg_lightium_spawn switch.data matches 1 in minecraft:overworld run forceload add -9991 -2000 -9983 -1871
execute if score #rg_lightium_spawn switch.data matches 1 in switch:game run forceload add -9991 -2000 -9983 -1871
execute if score #rg_lightium_spawn switch.data matches 1 in minecraft:overworld run forceload add -9982 -2000 -9973 -1871
execute if score #rg_lightium_spawn switch.data matches 1 in switch:game run forceload add -9982 -2000 -9973 -1871
execute if score #rg_lightium_spawn switch.data matches 1 in minecraft:overworld run forceload add -9972 -2000 -9964 -1871
execute if score #rg_lightium_spawn switch.data matches 1 in switch:game run forceload add -9972 -2000 -9964 -1871
execute if score #rg_lightium_spawn switch.data matches 1 in minecraft:overworld run forceload add -9963 -2000 -9955 -1871
execute if score #rg_lightium_spawn switch.data matches 1 in switch:game run forceload add -9963 -2000 -9955 -1871
execute if score #rg_lightium_spawn switch.data matches 1 in minecraft:overworld run forceload add -9954 -2000 -9946 -1871
execute if score #rg_lightium_spawn switch.data matches 1 in switch:game run forceload add -9954 -2000 -9946 -1871
execute if score #rg_lightium_spawn switch.data matches 1 in minecraft:overworld run forceload add -9945 -2000 -9937 -1871
execute if score #rg_lightium_spawn switch.data matches 1 in switch:game run forceload add -9945 -2000 -9937 -1871
execute if score #rg_lightium_spawn switch.data matches 1 in minecraft:overworld run forceload add -9936 -2000 -9927 -1871
execute if score #rg_lightium_spawn switch.data matches 1 in switch:game run forceload add -9936 -2000 -9927 -1871
execute if score #rg_lightium_spawn switch.data matches 1 in minecraft:overworld run forceload add -9926 -2000 -9918 -1871
execute if score #rg_lightium_spawn switch.data matches 1 in switch:game run forceload add -9926 -2000 -9918 -1871
execute if score #rg_lightium_spawn switch.data matches 1 in minecraft:overworld run forceload add -9917 -2000 -9909 -1871
execute if score #rg_lightium_spawn switch.data matches 1 in switch:game run forceload add -9917 -2000 -9909 -1871
execute if score #rg_lightium_spawn switch.data matches 1 in minecraft:overworld run forceload add -9908 -2000 -9900 -1871
execute if score #rg_lightium_spawn switch.data matches 1 in switch:game run forceload add -9908 -2000 -9900 -1871
execute if score #rg_lightium_spawn switch.data matches 1 in minecraft:overworld run forceload add -9899 -2000 -9890 -1871
execute if score #rg_lightium_spawn switch.data matches 1 in switch:game run forceload add -9899 -2000 -9890 -1871
execute if score #rg_lightium_spawn switch.data matches 1 in minecraft:overworld run forceload add -9889 -2000 -9881 -1871
execute if score #rg_lightium_spawn switch.data matches 1 in switch:game run forceload add -9889 -2000 -9881 -1871
execute if score #rg_lightium_spawn switch.data matches 1 in minecraft:overworld run forceload add -9880 -2000 -9871 -1871
execute if score #rg_lightium_spawn switch.data matches 1 in switch:game run forceload add -9880 -2000 -9871 -1871

execute if score #rg_lightium_spawn switch.data matches 1 run scoreboard players set #rg_lightium_spawn_y switch.data 100
execute if score #rg_lightium_spawn switch.data matches 1 run scoreboard players set #rg_lightium_spawn_mod switch.data 0
execute if score #rg_lightium_spawn switch.data matches ..616 summon marker run function switch:maps/survival/lightium_spawn/regeneration_on_marker

execute if score #rg_lightium_spawn switch.data matches 617.. in switch:game run kill @e[type=item,x=-9935,y=100,z=-1935,distance=..1000]
execute if score #rg_lightium_spawn switch.data matches 617.. run data remove storage switch:maps to_regenerate.lightium_spawn

execute if score #rg_lightium_spawn switch.data matches 617.. in minecraft:overworld run forceload remove -10000 -2000 -9992 -1871
execute if score #rg_lightium_spawn switch.data matches 617.. in switch:game run forceload remove -10000 -2000 -9992 -1871
execute if score #rg_lightium_spawn switch.data matches 617.. in minecraft:overworld run forceload remove -9991 -2000 -9983 -1871
execute if score #rg_lightium_spawn switch.data matches 617.. in switch:game run forceload remove -9991 -2000 -9983 -1871
execute if score #rg_lightium_spawn switch.data matches 617.. in minecraft:overworld run forceload remove -9982 -2000 -9973 -1871
execute if score #rg_lightium_spawn switch.data matches 617.. in switch:game run forceload remove -9982 -2000 -9973 -1871
execute if score #rg_lightium_spawn switch.data matches 617.. in minecraft:overworld run forceload remove -9972 -2000 -9964 -1871
execute if score #rg_lightium_spawn switch.data matches 617.. in switch:game run forceload remove -9972 -2000 -9964 -1871
execute if score #rg_lightium_spawn switch.data matches 617.. in minecraft:overworld run forceload remove -9963 -2000 -9955 -1871
execute if score #rg_lightium_spawn switch.data matches 617.. in switch:game run forceload remove -9963 -2000 -9955 -1871
execute if score #rg_lightium_spawn switch.data matches 617.. in minecraft:overworld run forceload remove -9954 -2000 -9946 -1871
execute if score #rg_lightium_spawn switch.data matches 617.. in switch:game run forceload remove -9954 -2000 -9946 -1871
execute if score #rg_lightium_spawn switch.data matches 617.. in minecraft:overworld run forceload remove -9945 -2000 -9937 -1871
execute if score #rg_lightium_spawn switch.data matches 617.. in switch:game run forceload remove -9945 -2000 -9937 -1871
execute if score #rg_lightium_spawn switch.data matches 617.. in minecraft:overworld run forceload remove -9936 -2000 -9927 -1871
execute if score #rg_lightium_spawn switch.data matches 617.. in switch:game run forceload remove -9936 -2000 -9927 -1871
execute if score #rg_lightium_spawn switch.data matches 617.. in minecraft:overworld run forceload remove -9926 -2000 -9918 -1871
execute if score #rg_lightium_spawn switch.data matches 617.. in switch:game run forceload remove -9926 -2000 -9918 -1871
execute if score #rg_lightium_spawn switch.data matches 617.. in minecraft:overworld run forceload remove -9917 -2000 -9909 -1871
execute if score #rg_lightium_spawn switch.data matches 617.. in switch:game run forceload remove -9917 -2000 -9909 -1871
execute if score #rg_lightium_spawn switch.data matches 617.. in minecraft:overworld run forceload remove -9908 -2000 -9900 -1871
execute if score #rg_lightium_spawn switch.data matches 617.. in switch:game run forceload remove -9908 -2000 -9900 -1871
execute if score #rg_lightium_spawn switch.data matches 617.. in minecraft:overworld run forceload remove -9899 -2000 -9890 -1871
execute if score #rg_lightium_spawn switch.data matches 617.. in switch:game run forceload remove -9899 -2000 -9890 -1871
execute if score #rg_lightium_spawn switch.data matches 617.. in minecraft:overworld run forceload remove -9889 -2000 -9881 -1871
execute if score #rg_lightium_spawn switch.data matches 617.. in switch:game run forceload remove -9889 -2000 -9881 -1871
execute if score #rg_lightium_spawn switch.data matches 617.. in minecraft:overworld run forceload remove -9880 -2000 -9871 -1871
execute if score #rg_lightium_spawn switch.data matches 617.. in switch:game run forceload remove -9880 -2000 -9871 -1871

execute if score #rg_lightium_spawn switch.data matches 617.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Lightium Spawn","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"30","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_lightium_spawn switch.data matches 617.. run function switch:engine/log_message/apply {message:"Map `Lightium Spawn` just regenerated!"}

execute if score #rg_lightium_spawn switch.data matches 617.. run scoreboard players reset #rg_lightium_spawn switch.data
execute if score #rg_lightium_spawn switch.data matches 1.. run schedule function switch:maps/survival/lightium_spawn/regenerate 1t

