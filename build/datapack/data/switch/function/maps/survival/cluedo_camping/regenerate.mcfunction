
#> switch:maps/survival/cluedo_camping/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/cluedo_camping/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_cluedo_camping switch.data 1
execute if score #rg_cluedo_camping switch.data matches 1 run data modify storage switch:maps to_regenerate.cluedo_camping set value 2b
execute if score #rg_cluedo_camping switch.data matches 1 in minecraft:overworld run forceload add -4000 -8000 -3990 -7906
execute if score #rg_cluedo_camping switch.data matches 1 in switch:game run forceload add -4000 -8000 -3990 -7906
execute if score #rg_cluedo_camping switch.data matches 1 in minecraft:overworld run forceload add -3989 -8000 -3979 -7906
execute if score #rg_cluedo_camping switch.data matches 1 in switch:game run forceload add -3989 -8000 -3979 -7906
execute if score #rg_cluedo_camping switch.data matches 1 in minecraft:overworld run forceload add -3978 -8000 -3967 -7906
execute if score #rg_cluedo_camping switch.data matches 1 in switch:game run forceload add -3978 -8000 -3967 -7906
execute if score #rg_cluedo_camping switch.data matches 1 in minecraft:overworld run forceload add -3966 -8000 -3956 -7906
execute if score #rg_cluedo_camping switch.data matches 1 in switch:game run forceload add -3966 -8000 -3956 -7906
execute if score #rg_cluedo_camping switch.data matches 1 in minecraft:overworld run forceload add -3955 -8000 -3945 -7906
execute if score #rg_cluedo_camping switch.data matches 1 in switch:game run forceload add -3955 -8000 -3945 -7906
execute if score #rg_cluedo_camping switch.data matches 1 in minecraft:overworld run forceload add -3944 -8000 -3934 -7906
execute if score #rg_cluedo_camping switch.data matches 1 in switch:game run forceload add -3944 -8000 -3934 -7906
execute if score #rg_cluedo_camping switch.data matches 1 in minecraft:overworld run forceload add -3933 -8000 -3923 -7906
execute if score #rg_cluedo_camping switch.data matches 1 in switch:game run forceload add -3933 -8000 -3923 -7906
execute if score #rg_cluedo_camping switch.data matches 1 in minecraft:overworld run forceload add -3922 -8000 -3911 -7906
execute if score #rg_cluedo_camping switch.data matches 1 in switch:game run forceload add -3922 -8000 -3911 -7906
execute if score #rg_cluedo_camping switch.data matches 1 in minecraft:overworld run forceload add -3910 -8000 -3900 -7906
execute if score #rg_cluedo_camping switch.data matches 1 in switch:game run forceload add -3910 -8000 -3900 -7906
execute if score #rg_cluedo_camping switch.data matches 1 in minecraft:overworld run forceload add -3899 -8000 -3888 -7906
execute if score #rg_cluedo_camping switch.data matches 1 in switch:game run forceload add -3899 -8000 -3888 -7906

execute if score #rg_cluedo_camping switch.data matches 1 run scoreboard players set #rg_cluedo_camping_y switch.data 100
execute if score #rg_cluedo_camping switch.data matches 1 run scoreboard players set #rg_cluedo_camping_mod switch.data 0
execute if score #rg_cluedo_camping switch.data matches ..240 summon marker run function switch:maps/survival/cluedo_camping/regeneration_on_marker

execute if score #rg_cluedo_camping switch.data matches 241.. in switch:game run kill @e[type=item,x=-3944,y=100,z=-7953,distance=..1000]
execute if score #rg_cluedo_camping switch.data matches 241.. run data remove storage switch:maps to_regenerate.cluedo_camping

execute if score #rg_cluedo_camping switch.data matches 241.. in minecraft:overworld run forceload remove -4000 -8000 -3990 -7906
execute if score #rg_cluedo_camping switch.data matches 241.. in switch:game run forceload remove -4000 -8000 -3990 -7906
execute if score #rg_cluedo_camping switch.data matches 241.. in minecraft:overworld run forceload remove -3989 -8000 -3979 -7906
execute if score #rg_cluedo_camping switch.data matches 241.. in switch:game run forceload remove -3989 -8000 -3979 -7906
execute if score #rg_cluedo_camping switch.data matches 241.. in minecraft:overworld run forceload remove -3978 -8000 -3967 -7906
execute if score #rg_cluedo_camping switch.data matches 241.. in switch:game run forceload remove -3978 -8000 -3967 -7906
execute if score #rg_cluedo_camping switch.data matches 241.. in minecraft:overworld run forceload remove -3966 -8000 -3956 -7906
execute if score #rg_cluedo_camping switch.data matches 241.. in switch:game run forceload remove -3966 -8000 -3956 -7906
execute if score #rg_cluedo_camping switch.data matches 241.. in minecraft:overworld run forceload remove -3955 -8000 -3945 -7906
execute if score #rg_cluedo_camping switch.data matches 241.. in switch:game run forceload remove -3955 -8000 -3945 -7906
execute if score #rg_cluedo_camping switch.data matches 241.. in minecraft:overworld run forceload remove -3944 -8000 -3934 -7906
execute if score #rg_cluedo_camping switch.data matches 241.. in switch:game run forceload remove -3944 -8000 -3934 -7906
execute if score #rg_cluedo_camping switch.data matches 241.. in minecraft:overworld run forceload remove -3933 -8000 -3923 -7906
execute if score #rg_cluedo_camping switch.data matches 241.. in switch:game run forceload remove -3933 -8000 -3923 -7906
execute if score #rg_cluedo_camping switch.data matches 241.. in minecraft:overworld run forceload remove -3922 -8000 -3911 -7906
execute if score #rg_cluedo_camping switch.data matches 241.. in switch:game run forceload remove -3922 -8000 -3911 -7906
execute if score #rg_cluedo_camping switch.data matches 241.. in minecraft:overworld run forceload remove -3910 -8000 -3900 -7906
execute if score #rg_cluedo_camping switch.data matches 241.. in switch:game run forceload remove -3910 -8000 -3900 -7906
execute if score #rg_cluedo_camping switch.data matches 241.. in minecraft:overworld run forceload remove -3899 -8000 -3888 -7906
execute if score #rg_cluedo_camping switch.data matches 241.. in switch:game run forceload remove -3899 -8000 -3888 -7906

execute if score #rg_cluedo_camping switch.data matches 241.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Cluedo Camping","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"12","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_cluedo_camping switch.data matches 241.. run function switch:engine/log_message/apply {message:"Map `Cluedo Camping` just regenerated!"}

execute if score #rg_cluedo_camping switch.data matches 241.. run scoreboard players reset #rg_cluedo_camping switch.data
execute if score #rg_cluedo_camping switch.data matches 1.. run schedule function switch:maps/survival/cluedo_camping/regenerate 1t

