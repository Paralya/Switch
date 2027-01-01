
#> switch:maps/survival/de_a_coudre_1/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/de_a_coudre_1/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_de_a_coudre_1 switch.data 1
execute if score #rg_de_a_coudre_1 switch.data matches 1 run data modify storage switch:maps to_regenerate.de_a_coudre_1 set value 2b
execute if score #rg_de_a_coudre_1 switch.data matches 1 in minecraft:overworld run forceload add 4000 -6000 4013 -5951
execute if score #rg_de_a_coudre_1 switch.data matches 1 in switch:game run forceload add 4000 -6000 4013 -5951
execute if score #rg_de_a_coudre_1 switch.data matches 1 in minecraft:overworld run forceload add 4014 -6000 4027 -5951
execute if score #rg_de_a_coudre_1 switch.data matches 1 in switch:game run forceload add 4014 -6000 4027 -5951
execute if score #rg_de_a_coudre_1 switch.data matches 1 in minecraft:overworld run forceload add 4028 -6000 4041 -5951
execute if score #rg_de_a_coudre_1 switch.data matches 1 in switch:game run forceload add 4028 -6000 4041 -5951
execute if score #rg_de_a_coudre_1 switch.data matches 1 in minecraft:overworld run forceload add 4042 -6000 4054 -5951
execute if score #rg_de_a_coudre_1 switch.data matches 1 in switch:game run forceload add 4042 -6000 4054 -5951
execute if score #rg_de_a_coudre_1 switch.data matches 1 in minecraft:overworld run forceload add 4055 -6000 4068 -5951
execute if score #rg_de_a_coudre_1 switch.data matches 1 in switch:game run forceload add 4055 -6000 4068 -5951
execute if score #rg_de_a_coudre_1 switch.data matches 1 in minecraft:overworld run forceload add 4069 -6000 4083 -5951
execute if score #rg_de_a_coudre_1 switch.data matches 1 in switch:game run forceload add 4069 -6000 4083 -5951

execute if score #rg_de_a_coudre_1 switch.data matches 1 run scoreboard players set #rg_de_a_coudre_1_y switch.data 100
execute if score #rg_de_a_coudre_1 switch.data matches 1 run scoreboard players set #rg_de_a_coudre_1_mod switch.data 0
execute if score #rg_de_a_coudre_1 switch.data matches ..642 summon marker run function switch:maps/survival/de_a_coudre_1/regeneration_on_marker

execute if score #rg_de_a_coudre_1 switch.data matches 643.. in switch:game run kill @e[type=item,x=4041,y=100,z=-5975,distance=..1000]
execute if score #rg_de_a_coudre_1 switch.data matches 643.. run data remove storage switch:maps to_regenerate.de_a_coudre_1

execute if score #rg_de_a_coudre_1 switch.data matches 643.. in minecraft:overworld run forceload remove 4000 -6000 4013 -5951
execute if score #rg_de_a_coudre_1 switch.data matches 643.. in switch:game run forceload remove 4000 -6000 4013 -5951
execute if score #rg_de_a_coudre_1 switch.data matches 643.. in minecraft:overworld run forceload remove 4014 -6000 4027 -5951
execute if score #rg_de_a_coudre_1 switch.data matches 643.. in switch:game run forceload remove 4014 -6000 4027 -5951
execute if score #rg_de_a_coudre_1 switch.data matches 643.. in minecraft:overworld run forceload remove 4028 -6000 4041 -5951
execute if score #rg_de_a_coudre_1 switch.data matches 643.. in switch:game run forceload remove 4028 -6000 4041 -5951
execute if score #rg_de_a_coudre_1 switch.data matches 643.. in minecraft:overworld run forceload remove 4042 -6000 4054 -5951
execute if score #rg_de_a_coudre_1 switch.data matches 643.. in switch:game run forceload remove 4042 -6000 4054 -5951
execute if score #rg_de_a_coudre_1 switch.data matches 643.. in minecraft:overworld run forceload remove 4055 -6000 4068 -5951
execute if score #rg_de_a_coudre_1 switch.data matches 643.. in switch:game run forceload remove 4055 -6000 4068 -5951
execute if score #rg_de_a_coudre_1 switch.data matches 643.. in minecraft:overworld run forceload remove 4069 -6000 4083 -5951
execute if score #rg_de_a_coudre_1 switch.data matches 643.. in switch:game run forceload remove 4069 -6000 4083 -5951

execute if score #rg_de_a_coudre_1 switch.data matches 643.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Dé à coudre 1","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"32","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_de_a_coudre_1 switch.data matches 643.. run function switch:engine/log_message/apply {message:"Map `Dé à coudre 1` just regenerated!"}

execute if score #rg_de_a_coudre_1 switch.data matches 643.. run scoreboard players reset #rg_de_a_coudre_1 switch.data
execute if score #rg_de_a_coudre_1 switch.data matches 1.. run schedule function switch:maps/survival/de_a_coudre_1/regenerate 1t

