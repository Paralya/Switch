
#> switch:maps/survival/nature_house/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/nature_house/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_nature_house switch.data 1
execute if score #rg_nature_house switch.data matches 1 run data modify storage switch:maps to_regenerate.nature_house set value 2b
execute if score #rg_nature_house switch.data matches 1 in minecraft:overworld run forceload add -8000 4000 -7990 4068
execute if score #rg_nature_house switch.data matches 1 in switch:game run forceload add -8000 4000 -7990 4068
execute if score #rg_nature_house switch.data matches 1 in minecraft:overworld run forceload add -7989 4000 -7978 4068
execute if score #rg_nature_house switch.data matches 1 in switch:game run forceload add -7989 4000 -7978 4068
execute if score #rg_nature_house switch.data matches 1 in minecraft:overworld run forceload add -7977 4000 -7967 4068
execute if score #rg_nature_house switch.data matches 1 in switch:game run forceload add -7977 4000 -7967 4068
execute if score #rg_nature_house switch.data matches 1 in minecraft:overworld run forceload add -7966 4000 -7956 4068
execute if score #rg_nature_house switch.data matches 1 in switch:game run forceload add -7966 4000 -7956 4068
execute if score #rg_nature_house switch.data matches 1 in minecraft:overworld run forceload add -7955 4000 -7944 4068
execute if score #rg_nature_house switch.data matches 1 in switch:game run forceload add -7955 4000 -7944 4068
execute if score #rg_nature_house switch.data matches 1 in minecraft:overworld run forceload add -7943 4000 -7932 4068
execute if score #rg_nature_house switch.data matches 1 in switch:game run forceload add -7943 4000 -7932 4068

execute if score #rg_nature_house switch.data matches 1 run scoreboard players set #rg_nature_house_y switch.data 100
execute if score #rg_nature_house switch.data matches 1 run scoreboard players set #rg_nature_house_mod switch.data 0
execute if score #rg_nature_house switch.data matches ..228 summon marker run function switch:maps/survival/nature_house/regeneration_on_marker

execute if score #rg_nature_house switch.data matches 229.. in switch:game run kill @e[type=item,x=-7966,y=100,z=4034,distance=..1000]
execute if score #rg_nature_house switch.data matches 229.. run data remove storage switch:maps to_regenerate.nature_house

execute if score #rg_nature_house switch.data matches 229.. in minecraft:overworld run forceload remove -8000 4000 -7990 4068
execute if score #rg_nature_house switch.data matches 229.. in switch:game run forceload remove -8000 4000 -7990 4068
execute if score #rg_nature_house switch.data matches 229.. in minecraft:overworld run forceload remove -7989 4000 -7978 4068
execute if score #rg_nature_house switch.data matches 229.. in switch:game run forceload remove -7989 4000 -7978 4068
execute if score #rg_nature_house switch.data matches 229.. in minecraft:overworld run forceload remove -7977 4000 -7967 4068
execute if score #rg_nature_house switch.data matches 229.. in switch:game run forceload remove -7977 4000 -7967 4068
execute if score #rg_nature_house switch.data matches 229.. in minecraft:overworld run forceload remove -7966 4000 -7956 4068
execute if score #rg_nature_house switch.data matches 229.. in switch:game run forceload remove -7966 4000 -7956 4068
execute if score #rg_nature_house switch.data matches 229.. in minecraft:overworld run forceload remove -7955 4000 -7944 4068
execute if score #rg_nature_house switch.data matches 229.. in switch:game run forceload remove -7955 4000 -7944 4068
execute if score #rg_nature_house switch.data matches 229.. in minecraft:overworld run forceload remove -7943 4000 -7932 4068
execute if score #rg_nature_house switch.data matches 229.. in switch:game run forceload remove -7943 4000 -7932 4068

execute if score #rg_nature_house switch.data matches 229.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Nature House","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"11","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_nature_house switch.data matches 229.. run function switch:engine/log_message/apply {message:"Map `Nature House` just regenerated!"}

execute if score #rg_nature_house switch.data matches 229.. run scoreboard players reset #rg_nature_house switch.data
execute if score #rg_nature_house switch.data matches 1.. run schedule function switch:maps/survival/nature_house/regenerate 1t

