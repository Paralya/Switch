
#> switch:maps/survival/pitch_creep_1/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/pitch_creep_1/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_pitch_creep_1 switch.data 1
execute if score #rg_pitch_creep_1 switch.data matches 1 run data modify storage switch:maps to_regenerate.pitch_creep_1 set value 2b
execute if score #rg_pitch_creep_1 switch.data matches 1 in minecraft:overworld run forceload add -4000 -4000 -3993 -3960
execute if score #rg_pitch_creep_1 switch.data matches 1 in switch:game run forceload add -4000 -4000 -3993 -3960
execute if score #rg_pitch_creep_1 switch.data matches 1 in minecraft:overworld run forceload add -3992 -4000 -3985 -3960
execute if score #rg_pitch_creep_1 switch.data matches 1 in switch:game run forceload add -3992 -4000 -3985 -3960
execute if score #rg_pitch_creep_1 switch.data matches 1 in minecraft:overworld run forceload add -3984 -4000 -3977 -3960
execute if score #rg_pitch_creep_1 switch.data matches 1 in switch:game run forceload add -3984 -4000 -3977 -3960
execute if score #rg_pitch_creep_1 switch.data matches 1 in minecraft:overworld run forceload add -3976 -4000 -3969 -3960
execute if score #rg_pitch_creep_1 switch.data matches 1 in switch:game run forceload add -3976 -4000 -3969 -3960
execute if score #rg_pitch_creep_1 switch.data matches 1 in minecraft:overworld run forceload add -3968 -4000 -3960 -3960
execute if score #rg_pitch_creep_1 switch.data matches 1 in switch:game run forceload add -3968 -4000 -3960 -3960

execute if score #rg_pitch_creep_1 switch.data matches 1 run scoreboard players set #rg_pitch_creep_1_y switch.data 100
execute if score #rg_pitch_creep_1 switch.data matches 1 run scoreboard players set #rg_pitch_creep_1_mod switch.data 0
execute if score #rg_pitch_creep_1 switch.data matches ..205 summon marker run function switch:maps/survival/pitch_creep_1/regeneration_on_marker

execute if score #rg_pitch_creep_1 switch.data matches 206.. in switch:game run kill @e[type=item,x=-3980,y=100,z=-3980,distance=..1000]
execute if score #rg_pitch_creep_1 switch.data matches 206.. run data remove storage switch:maps to_regenerate.pitch_creep_1

execute if score #rg_pitch_creep_1 switch.data matches 206.. in minecraft:overworld run forceload remove -4000 -4000 -3993 -3960
execute if score #rg_pitch_creep_1 switch.data matches 206.. in switch:game run forceload remove -4000 -4000 -3993 -3960
execute if score #rg_pitch_creep_1 switch.data matches 206.. in minecraft:overworld run forceload remove -3992 -4000 -3985 -3960
execute if score #rg_pitch_creep_1 switch.data matches 206.. in switch:game run forceload remove -3992 -4000 -3985 -3960
execute if score #rg_pitch_creep_1 switch.data matches 206.. in minecraft:overworld run forceload remove -3984 -4000 -3977 -3960
execute if score #rg_pitch_creep_1 switch.data matches 206.. in switch:game run forceload remove -3984 -4000 -3977 -3960
execute if score #rg_pitch_creep_1 switch.data matches 206.. in minecraft:overworld run forceload remove -3976 -4000 -3969 -3960
execute if score #rg_pitch_creep_1 switch.data matches 206.. in switch:game run forceload remove -3976 -4000 -3969 -3960
execute if score #rg_pitch_creep_1 switch.data matches 206.. in minecraft:overworld run forceload remove -3968 -4000 -3960 -3960
execute if score #rg_pitch_creep_1 switch.data matches 206.. in switch:game run forceload remove -3968 -4000 -3960 -3960

execute if score #rg_pitch_creep_1 switch.data matches 206.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Pitch Creep Wood","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"10","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_pitch_creep_1 switch.data matches 206.. run function switch:engine/log_message/apply {message:"Map `Pitch Creep Wood` just regenerated!"}

execute if score #rg_pitch_creep_1 switch.data matches 206.. run scoreboard players reset #rg_pitch_creep_1 switch.data
execute if score #rg_pitch_creep_1 switch.data matches 1.. run schedule function switch:maps/survival/pitch_creep_1/regenerate 1t

