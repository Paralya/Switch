
#> switch:maps/survival/new_grounds/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/new_grounds/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_new_grounds switch.data 1
execute if score #rg_new_grounds switch.data matches 1 run data modify storage switch:maps to_regenerate.new_grounds set value 2b
execute if score #rg_new_grounds switch.data matches 1 in minecraft:overworld run forceload add -6000 0 -5991 93
execute if score #rg_new_grounds switch.data matches 1 in switch:game run forceload add -6000 0 -5991 93
execute if score #rg_new_grounds switch.data matches 1 in minecraft:overworld run forceload add -5990 0 -5980 93
execute if score #rg_new_grounds switch.data matches 1 in switch:game run forceload add -5990 0 -5980 93
execute if score #rg_new_grounds switch.data matches 1 in minecraft:overworld run forceload add -5979 0 -5970 93
execute if score #rg_new_grounds switch.data matches 1 in switch:game run forceload add -5979 0 -5970 93
execute if score #rg_new_grounds switch.data matches 1 in minecraft:overworld run forceload add -5969 0 -5960 93
execute if score #rg_new_grounds switch.data matches 1 in switch:game run forceload add -5969 0 -5960 93
execute if score #rg_new_grounds switch.data matches 1 in minecraft:overworld run forceload add -5959 0 -5949 93
execute if score #rg_new_grounds switch.data matches 1 in switch:game run forceload add -5959 0 -5949 93
execute if score #rg_new_grounds switch.data matches 1 in minecraft:overworld run forceload add -5948 0 -5939 93
execute if score #rg_new_grounds switch.data matches 1 in switch:game run forceload add -5948 0 -5939 93
execute if score #rg_new_grounds switch.data matches 1 in minecraft:overworld run forceload add -5938 0 -5929 93
execute if score #rg_new_grounds switch.data matches 1 in switch:game run forceload add -5938 0 -5929 93
execute if score #rg_new_grounds switch.data matches 1 in minecraft:overworld run forceload add -5928 0 -5918 93
execute if score #rg_new_grounds switch.data matches 1 in switch:game run forceload add -5928 0 -5918 93
execute if score #rg_new_grounds switch.data matches 1 in minecraft:overworld run forceload add -5917 0 -5907 93
execute if score #rg_new_grounds switch.data matches 1 in switch:game run forceload add -5917 0 -5907 93

execute if score #rg_new_grounds switch.data matches 1 run scoreboard players set #rg_new_grounds_y switch.data 100
execute if score #rg_new_grounds switch.data matches 1 run scoreboard players set #rg_new_grounds_mod switch.data 0
execute if score #rg_new_grounds switch.data matches ..378 summon marker run function switch:maps/survival/new_grounds/regeneration_on_marker

execute if score #rg_new_grounds switch.data matches 379.. in switch:game run kill @e[type=item,x=-5953,y=100,z=46,distance=..1000]
execute if score #rg_new_grounds switch.data matches 379.. run data remove storage switch:maps to_regenerate.new_grounds

execute if score #rg_new_grounds switch.data matches 379.. in minecraft:overworld run forceload remove -6000 0 -5991 93
execute if score #rg_new_grounds switch.data matches 379.. in switch:game run forceload remove -6000 0 -5991 93
execute if score #rg_new_grounds switch.data matches 379.. in minecraft:overworld run forceload remove -5990 0 -5980 93
execute if score #rg_new_grounds switch.data matches 379.. in switch:game run forceload remove -5990 0 -5980 93
execute if score #rg_new_grounds switch.data matches 379.. in minecraft:overworld run forceload remove -5979 0 -5970 93
execute if score #rg_new_grounds switch.data matches 379.. in switch:game run forceload remove -5979 0 -5970 93
execute if score #rg_new_grounds switch.data matches 379.. in minecraft:overworld run forceload remove -5969 0 -5960 93
execute if score #rg_new_grounds switch.data matches 379.. in switch:game run forceload remove -5969 0 -5960 93
execute if score #rg_new_grounds switch.data matches 379.. in minecraft:overworld run forceload remove -5959 0 -5949 93
execute if score #rg_new_grounds switch.data matches 379.. in switch:game run forceload remove -5959 0 -5949 93
execute if score #rg_new_grounds switch.data matches 379.. in minecraft:overworld run forceload remove -5948 0 -5939 93
execute if score #rg_new_grounds switch.data matches 379.. in switch:game run forceload remove -5948 0 -5939 93
execute if score #rg_new_grounds switch.data matches 379.. in minecraft:overworld run forceload remove -5938 0 -5929 93
execute if score #rg_new_grounds switch.data matches 379.. in switch:game run forceload remove -5938 0 -5929 93
execute if score #rg_new_grounds switch.data matches 379.. in minecraft:overworld run forceload remove -5928 0 -5918 93
execute if score #rg_new_grounds switch.data matches 379.. in switch:game run forceload remove -5928 0 -5918 93
execute if score #rg_new_grounds switch.data matches 379.. in minecraft:overworld run forceload remove -5917 0 -5907 93
execute if score #rg_new_grounds switch.data matches 379.. in switch:game run forceload remove -5917 0 -5907 93

execute if score #rg_new_grounds switch.data matches 379.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"New Grounds","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"18","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_new_grounds switch.data matches 379.. run function switch:engine/log_message/apply {message:"Map `New Grounds` just regenerated!"}

execute if score #rg_new_grounds switch.data matches 379.. run scoreboard players reset #rg_new_grounds switch.data
execute if score #rg_new_grounds switch.data matches 1.. run schedule function switch:maps/survival/new_grounds/regenerate 1t

