
#> switch:maps/survival/survival_boat/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/survival_boat/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_survival_boat switch.data 1
execute if score #rg_survival_boat switch.data matches 1 run data modify storage switch:maps to_regenerate.survival_boat set value 2b
execute if score #rg_survival_boat switch.data matches 1 in minecraft:overworld run forceload add -8000 6000 -7991 6102
execute if score #rg_survival_boat switch.data matches 1 in switch:game run forceload add -8000 6000 -7991 6102
execute if score #rg_survival_boat switch.data matches 1 in minecraft:overworld run forceload add -7990 6000 -7980 6102
execute if score #rg_survival_boat switch.data matches 1 in switch:game run forceload add -7990 6000 -7980 6102
execute if score #rg_survival_boat switch.data matches 1 in minecraft:overworld run forceload add -7979 6000 -7969 6102
execute if score #rg_survival_boat switch.data matches 1 in switch:game run forceload add -7979 6000 -7969 6102
execute if score #rg_survival_boat switch.data matches 1 in minecraft:overworld run forceload add -7968 6000 -7959 6102
execute if score #rg_survival_boat switch.data matches 1 in switch:game run forceload add -7968 6000 -7959 6102
execute if score #rg_survival_boat switch.data matches 1 in minecraft:overworld run forceload add -7958 6000 -7949 6102
execute if score #rg_survival_boat switch.data matches 1 in switch:game run forceload add -7958 6000 -7949 6102
execute if score #rg_survival_boat switch.data matches 1 in minecraft:overworld run forceload add -7948 6000 -7938 6102
execute if score #rg_survival_boat switch.data matches 1 in switch:game run forceload add -7948 6000 -7938 6102
execute if score #rg_survival_boat switch.data matches 1 in minecraft:overworld run forceload add -7937 6000 -7927 6102
execute if score #rg_survival_boat switch.data matches 1 in switch:game run forceload add -7937 6000 -7927 6102
execute if score #rg_survival_boat switch.data matches 1 in minecraft:overworld run forceload add -7926 6000 -7917 6102
execute if score #rg_survival_boat switch.data matches 1 in switch:game run forceload add -7926 6000 -7917 6102
execute if score #rg_survival_boat switch.data matches 1 in minecraft:overworld run forceload add -7916 6000 -7907 6102
execute if score #rg_survival_boat switch.data matches 1 in switch:game run forceload add -7916 6000 -7907 6102
execute if score #rg_survival_boat switch.data matches 1 in minecraft:overworld run forceload add -7906 6000 -7896 6102
execute if score #rg_survival_boat switch.data matches 1 in switch:game run forceload add -7906 6000 -7896 6102
execute if score #rg_survival_boat switch.data matches 1 in minecraft:overworld run forceload add -7895 6000 -7885 6102
execute if score #rg_survival_boat switch.data matches 1 in switch:game run forceload add -7895 6000 -7885 6102
execute if score #rg_survival_boat switch.data matches 1 in minecraft:overworld run forceload add -7884 6000 -7874 6102
execute if score #rg_survival_boat switch.data matches 1 in switch:game run forceload add -7884 6000 -7874 6102

execute if score #rg_survival_boat switch.data matches 1 run scoreboard players set #rg_survival_boat_y switch.data 100
execute if score #rg_survival_boat switch.data matches 1 run scoreboard players set #rg_survival_boat_mod switch.data 0
execute if score #rg_survival_boat switch.data matches ..1200 summon marker run function switch:maps/survival/survival_boat/regeneration_on_marker

execute if score #rg_survival_boat switch.data matches 1201.. in switch:game run kill @e[type=item,x=-7937,y=100,z=6051,distance=..1000]
execute if score #rg_survival_boat switch.data matches 1201.. run data remove storage switch:maps to_regenerate.survival_boat

execute if score #rg_survival_boat switch.data matches 1201.. in minecraft:overworld run forceload remove -8000 6000 -7991 6102
execute if score #rg_survival_boat switch.data matches 1201.. in switch:game run forceload remove -8000 6000 -7991 6102
execute if score #rg_survival_boat switch.data matches 1201.. in minecraft:overworld run forceload remove -7990 6000 -7980 6102
execute if score #rg_survival_boat switch.data matches 1201.. in switch:game run forceload remove -7990 6000 -7980 6102
execute if score #rg_survival_boat switch.data matches 1201.. in minecraft:overworld run forceload remove -7979 6000 -7969 6102
execute if score #rg_survival_boat switch.data matches 1201.. in switch:game run forceload remove -7979 6000 -7969 6102
execute if score #rg_survival_boat switch.data matches 1201.. in minecraft:overworld run forceload remove -7968 6000 -7959 6102
execute if score #rg_survival_boat switch.data matches 1201.. in switch:game run forceload remove -7968 6000 -7959 6102
execute if score #rg_survival_boat switch.data matches 1201.. in minecraft:overworld run forceload remove -7958 6000 -7949 6102
execute if score #rg_survival_boat switch.data matches 1201.. in switch:game run forceload remove -7958 6000 -7949 6102
execute if score #rg_survival_boat switch.data matches 1201.. in minecraft:overworld run forceload remove -7948 6000 -7938 6102
execute if score #rg_survival_boat switch.data matches 1201.. in switch:game run forceload remove -7948 6000 -7938 6102
execute if score #rg_survival_boat switch.data matches 1201.. in minecraft:overworld run forceload remove -7937 6000 -7927 6102
execute if score #rg_survival_boat switch.data matches 1201.. in switch:game run forceload remove -7937 6000 -7927 6102
execute if score #rg_survival_boat switch.data matches 1201.. in minecraft:overworld run forceload remove -7926 6000 -7917 6102
execute if score #rg_survival_boat switch.data matches 1201.. in switch:game run forceload remove -7926 6000 -7917 6102
execute if score #rg_survival_boat switch.data matches 1201.. in minecraft:overworld run forceload remove -7916 6000 -7907 6102
execute if score #rg_survival_boat switch.data matches 1201.. in switch:game run forceload remove -7916 6000 -7907 6102
execute if score #rg_survival_boat switch.data matches 1201.. in minecraft:overworld run forceload remove -7906 6000 -7896 6102
execute if score #rg_survival_boat switch.data matches 1201.. in switch:game run forceload remove -7906 6000 -7896 6102
execute if score #rg_survival_boat switch.data matches 1201.. in minecraft:overworld run forceload remove -7895 6000 -7885 6102
execute if score #rg_survival_boat switch.data matches 1201.. in switch:game run forceload remove -7895 6000 -7885 6102
execute if score #rg_survival_boat switch.data matches 1201.. in minecraft:overworld run forceload remove -7884 6000 -7874 6102
execute if score #rg_survival_boat switch.data matches 1201.. in switch:game run forceload remove -7884 6000 -7874 6102

execute if score #rg_survival_boat switch.data matches 1201.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Survival Boat","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"1","color":"#FFA600"},{"text":"m","color":"#FFE60A"},{"text":"00","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_survival_boat switch.data matches 1201.. run function switch:engine/log_message/apply {message:"Map `Survival Boat` just regenerated!"}

execute if score #rg_survival_boat switch.data matches 1201.. run scoreboard players reset #rg_survival_boat switch.data
execute if score #rg_survival_boat switch.data matches 1.. run schedule function switch:maps/survival/survival_boat/regenerate 1t

