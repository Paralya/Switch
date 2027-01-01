
#> switch:maps/survival/la_juste_recette/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/la_juste_recette/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_la_juste_recette switch.data 1
execute if score #rg_la_juste_recette switch.data matches 1 run data modify storage switch:maps to_regenerate.la_juste_recette set value 2b
execute if score #rg_la_juste_recette switch.data matches 1 in minecraft:overworld run forceload add 0 -8000 9 -7876
execute if score #rg_la_juste_recette switch.data matches 1 in switch:game run forceload add 0 -8000 9 -7876
execute if score #rg_la_juste_recette switch.data matches 1 in minecraft:overworld run forceload add 10 -8000 18 -7876
execute if score #rg_la_juste_recette switch.data matches 1 in switch:game run forceload add 10 -8000 18 -7876
execute if score #rg_la_juste_recette switch.data matches 1 in minecraft:overworld run forceload add 19 -8000 28 -7876
execute if score #rg_la_juste_recette switch.data matches 1 in switch:game run forceload add 19 -8000 28 -7876
execute if score #rg_la_juste_recette switch.data matches 1 in minecraft:overworld run forceload add 29 -8000 37 -7876
execute if score #rg_la_juste_recette switch.data matches 1 in switch:game run forceload add 29 -8000 37 -7876
execute if score #rg_la_juste_recette switch.data matches 1 in minecraft:overworld run forceload add 38 -8000 47 -7876
execute if score #rg_la_juste_recette switch.data matches 1 in switch:game run forceload add 38 -8000 47 -7876
execute if score #rg_la_juste_recette switch.data matches 1 in minecraft:overworld run forceload add 48 -8000 56 -7876
execute if score #rg_la_juste_recette switch.data matches 1 in switch:game run forceload add 48 -8000 56 -7876
execute if score #rg_la_juste_recette switch.data matches 1 in minecraft:overworld run forceload add 57 -8000 66 -7876
execute if score #rg_la_juste_recette switch.data matches 1 in switch:game run forceload add 57 -8000 66 -7876
execute if score #rg_la_juste_recette switch.data matches 1 in minecraft:overworld run forceload add 67 -8000 75 -7876
execute if score #rg_la_juste_recette switch.data matches 1 in switch:game run forceload add 67 -8000 75 -7876
execute if score #rg_la_juste_recette switch.data matches 1 in minecraft:overworld run forceload add 76 -8000 85 -7876
execute if score #rg_la_juste_recette switch.data matches 1 in switch:game run forceload add 76 -8000 85 -7876
execute if score #rg_la_juste_recette switch.data matches 1 in minecraft:overworld run forceload add 86 -8000 94 -7876
execute if score #rg_la_juste_recette switch.data matches 1 in switch:game run forceload add 86 -8000 94 -7876
execute if score #rg_la_juste_recette switch.data matches 1 in minecraft:overworld run forceload add 95 -8000 104 -7876
execute if score #rg_la_juste_recette switch.data matches 1 in switch:game run forceload add 95 -8000 104 -7876
execute if score #rg_la_juste_recette switch.data matches 1 in minecraft:overworld run forceload add 105 -8000 113 -7876
execute if score #rg_la_juste_recette switch.data matches 1 in switch:game run forceload add 105 -8000 113 -7876
execute if score #rg_la_juste_recette switch.data matches 1 in minecraft:overworld run forceload add 114 -8000 124 -7876
execute if score #rg_la_juste_recette switch.data matches 1 in switch:game run forceload add 114 -8000 124 -7876

execute if score #rg_la_juste_recette switch.data matches 1 run scoreboard players set #rg_la_juste_recette_y switch.data 100
execute if score #rg_la_juste_recette switch.data matches 1 run scoreboard players set #rg_la_juste_recette_mod switch.data 0
execute if score #rg_la_juste_recette switch.data matches ..481 summon marker run function switch:maps/survival/la_juste_recette/regeneration_on_marker

execute if score #rg_la_juste_recette switch.data matches 482.. in switch:game run kill @e[type=item,x=62,y=100,z=-7938,distance=..1000]
execute if score #rg_la_juste_recette switch.data matches 482.. run data remove storage switch:maps to_regenerate.la_juste_recette

execute if score #rg_la_juste_recette switch.data matches 482.. in minecraft:overworld run forceload remove 0 -8000 9 -7876
execute if score #rg_la_juste_recette switch.data matches 482.. in switch:game run forceload remove 0 -8000 9 -7876
execute if score #rg_la_juste_recette switch.data matches 482.. in minecraft:overworld run forceload remove 10 -8000 18 -7876
execute if score #rg_la_juste_recette switch.data matches 482.. in switch:game run forceload remove 10 -8000 18 -7876
execute if score #rg_la_juste_recette switch.data matches 482.. in minecraft:overworld run forceload remove 19 -8000 28 -7876
execute if score #rg_la_juste_recette switch.data matches 482.. in switch:game run forceload remove 19 -8000 28 -7876
execute if score #rg_la_juste_recette switch.data matches 482.. in minecraft:overworld run forceload remove 29 -8000 37 -7876
execute if score #rg_la_juste_recette switch.data matches 482.. in switch:game run forceload remove 29 -8000 37 -7876
execute if score #rg_la_juste_recette switch.data matches 482.. in minecraft:overworld run forceload remove 38 -8000 47 -7876
execute if score #rg_la_juste_recette switch.data matches 482.. in switch:game run forceload remove 38 -8000 47 -7876
execute if score #rg_la_juste_recette switch.data matches 482.. in minecraft:overworld run forceload remove 48 -8000 56 -7876
execute if score #rg_la_juste_recette switch.data matches 482.. in switch:game run forceload remove 48 -8000 56 -7876
execute if score #rg_la_juste_recette switch.data matches 482.. in minecraft:overworld run forceload remove 57 -8000 66 -7876
execute if score #rg_la_juste_recette switch.data matches 482.. in switch:game run forceload remove 57 -8000 66 -7876
execute if score #rg_la_juste_recette switch.data matches 482.. in minecraft:overworld run forceload remove 67 -8000 75 -7876
execute if score #rg_la_juste_recette switch.data matches 482.. in switch:game run forceload remove 67 -8000 75 -7876
execute if score #rg_la_juste_recette switch.data matches 482.. in minecraft:overworld run forceload remove 76 -8000 85 -7876
execute if score #rg_la_juste_recette switch.data matches 482.. in switch:game run forceload remove 76 -8000 85 -7876
execute if score #rg_la_juste_recette switch.data matches 482.. in minecraft:overworld run forceload remove 86 -8000 94 -7876
execute if score #rg_la_juste_recette switch.data matches 482.. in switch:game run forceload remove 86 -8000 94 -7876
execute if score #rg_la_juste_recette switch.data matches 482.. in minecraft:overworld run forceload remove 95 -8000 104 -7876
execute if score #rg_la_juste_recette switch.data matches 482.. in switch:game run forceload remove 95 -8000 104 -7876
execute if score #rg_la_juste_recette switch.data matches 482.. in minecraft:overworld run forceload remove 105 -8000 113 -7876
execute if score #rg_la_juste_recette switch.data matches 482.. in switch:game run forceload remove 105 -8000 113 -7876
execute if score #rg_la_juste_recette switch.data matches 482.. in minecraft:overworld run forceload remove 114 -8000 124 -7876
execute if score #rg_la_juste_recette switch.data matches 482.. in switch:game run forceload remove 114 -8000 124 -7876

execute if score #rg_la_juste_recette switch.data matches 482.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"La Juste Recette","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"24","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_la_juste_recette switch.data matches 482.. run function switch:engine/log_message/apply {message:"Map `La Juste Recette` just regenerated!"}

execute if score #rg_la_juste_recette switch.data matches 482.. run scoreboard players reset #rg_la_juste_recette switch.data
execute if score #rg_la_juste_recette switch.data matches 1.. run schedule function switch:maps/survival/la_juste_recette/regenerate 1t

