
#> switch:maps/survival/sheepwars_dirigeables/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/sheepwars_dirigeables/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_sheepwars_dirigeables switch.data 1
execute if score #rg_sheepwars_dirigeables switch.data matches 1 run data modify storage switch:maps to_regenerate.sheepwars_dirigeables set value 2b
execute if score #rg_sheepwars_dirigeables switch.data matches 1 in minecraft:overworld run forceload add -10000 -8000 -9990 -7897
execute if score #rg_sheepwars_dirigeables switch.data matches 1 in switch:game run forceload add -10000 -8000 -9990 -7897
execute if score #rg_sheepwars_dirigeables switch.data matches 1 in minecraft:overworld run forceload add -9989 -8000 -9980 -7897
execute if score #rg_sheepwars_dirigeables switch.data matches 1 in switch:game run forceload add -9989 -8000 -9980 -7897
execute if score #rg_sheepwars_dirigeables switch.data matches 1 in minecraft:overworld run forceload add -9979 -8000 -9969 -7897
execute if score #rg_sheepwars_dirigeables switch.data matches 1 in switch:game run forceload add -9979 -8000 -9969 -7897
execute if score #rg_sheepwars_dirigeables switch.data matches 1 in minecraft:overworld run forceload add -9968 -8000 -9958 -7897
execute if score #rg_sheepwars_dirigeables switch.data matches 1 in switch:game run forceload add -9968 -8000 -9958 -7897
execute if score #rg_sheepwars_dirigeables switch.data matches 1 in minecraft:overworld run forceload add -9957 -8000 -9947 -7897
execute if score #rg_sheepwars_dirigeables switch.data matches 1 in switch:game run forceload add -9957 -8000 -9947 -7897
execute if score #rg_sheepwars_dirigeables switch.data matches 1 in minecraft:overworld run forceload add -9946 -8000 -9937 -7897
execute if score #rg_sheepwars_dirigeables switch.data matches 1 in switch:game run forceload add -9946 -8000 -9937 -7897
execute if score #rg_sheepwars_dirigeables switch.data matches 1 in minecraft:overworld run forceload add -9936 -8000 -9926 -7897
execute if score #rg_sheepwars_dirigeables switch.data matches 1 in switch:game run forceload add -9936 -8000 -9926 -7897
execute if score #rg_sheepwars_dirigeables switch.data matches 1 in minecraft:overworld run forceload add -9925 -8000 -9915 -7897
execute if score #rg_sheepwars_dirigeables switch.data matches 1 in switch:game run forceload add -9925 -8000 -9915 -7897
execute if score #rg_sheepwars_dirigeables switch.data matches 1 in minecraft:overworld run forceload add -9914 -8000 -9905 -7897
execute if score #rg_sheepwars_dirigeables switch.data matches 1 in switch:game run forceload add -9914 -8000 -9905 -7897
execute if score #rg_sheepwars_dirigeables switch.data matches 1 in minecraft:overworld run forceload add -9904 -8000 -9893 -7897
execute if score #rg_sheepwars_dirigeables switch.data matches 1 in switch:game run forceload add -9904 -8000 -9893 -7897

execute if score #rg_sheepwars_dirigeables switch.data matches 1 run scoreboard players set #rg_sheepwars_dirigeables_y switch.data 100
execute if score #rg_sheepwars_dirigeables switch.data matches 1 run scoreboard players set #rg_sheepwars_dirigeables_mod switch.data 0
execute if score #rg_sheepwars_dirigeables switch.data matches ..890 summon marker run function switch:maps/survival/sheepwars_dirigeables/regeneration_on_marker

execute if score #rg_sheepwars_dirigeables switch.data matches 891.. in switch:game run kill @e[type=item,x=-9946,y=100,z=-7948,distance=..1000]
execute if score #rg_sheepwars_dirigeables switch.data matches 891.. run data remove storage switch:maps to_regenerate.sheepwars_dirigeables

execute if score #rg_sheepwars_dirigeables switch.data matches 891.. in minecraft:overworld run forceload remove -10000 -8000 -9990 -7897
execute if score #rg_sheepwars_dirigeables switch.data matches 891.. in switch:game run forceload remove -10000 -8000 -9990 -7897
execute if score #rg_sheepwars_dirigeables switch.data matches 891.. in minecraft:overworld run forceload remove -9989 -8000 -9980 -7897
execute if score #rg_sheepwars_dirigeables switch.data matches 891.. in switch:game run forceload remove -9989 -8000 -9980 -7897
execute if score #rg_sheepwars_dirigeables switch.data matches 891.. in minecraft:overworld run forceload remove -9979 -8000 -9969 -7897
execute if score #rg_sheepwars_dirigeables switch.data matches 891.. in switch:game run forceload remove -9979 -8000 -9969 -7897
execute if score #rg_sheepwars_dirigeables switch.data matches 891.. in minecraft:overworld run forceload remove -9968 -8000 -9958 -7897
execute if score #rg_sheepwars_dirigeables switch.data matches 891.. in switch:game run forceload remove -9968 -8000 -9958 -7897
execute if score #rg_sheepwars_dirigeables switch.data matches 891.. in minecraft:overworld run forceload remove -9957 -8000 -9947 -7897
execute if score #rg_sheepwars_dirigeables switch.data matches 891.. in switch:game run forceload remove -9957 -8000 -9947 -7897
execute if score #rg_sheepwars_dirigeables switch.data matches 891.. in minecraft:overworld run forceload remove -9946 -8000 -9937 -7897
execute if score #rg_sheepwars_dirigeables switch.data matches 891.. in switch:game run forceload remove -9946 -8000 -9937 -7897
execute if score #rg_sheepwars_dirigeables switch.data matches 891.. in minecraft:overworld run forceload remove -9936 -8000 -9926 -7897
execute if score #rg_sheepwars_dirigeables switch.data matches 891.. in switch:game run forceload remove -9936 -8000 -9926 -7897
execute if score #rg_sheepwars_dirigeables switch.data matches 891.. in minecraft:overworld run forceload remove -9925 -8000 -9915 -7897
execute if score #rg_sheepwars_dirigeables switch.data matches 891.. in switch:game run forceload remove -9925 -8000 -9915 -7897
execute if score #rg_sheepwars_dirigeables switch.data matches 891.. in minecraft:overworld run forceload remove -9914 -8000 -9905 -7897
execute if score #rg_sheepwars_dirigeables switch.data matches 891.. in switch:game run forceload remove -9914 -8000 -9905 -7897
execute if score #rg_sheepwars_dirigeables switch.data matches 891.. in minecraft:overworld run forceload remove -9904 -8000 -9893 -7897
execute if score #rg_sheepwars_dirigeables switch.data matches 891.. in switch:game run forceload remove -9904 -8000 -9893 -7897

execute if score #rg_sheepwars_dirigeables switch.data matches 891.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Sheepwars Dirigeables","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"44","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_sheepwars_dirigeables switch.data matches 891.. run function switch:engine/log_message/apply {message:"Map `Sheepwars Dirigeables` just regenerated!"}

execute if score #rg_sheepwars_dirigeables switch.data matches 891.. run scoreboard players reset #rg_sheepwars_dirigeables switch.data
execute if score #rg_sheepwars_dirigeables switch.data matches 1.. run schedule function switch:maps/survival/sheepwars_dirigeables/regenerate 1t

