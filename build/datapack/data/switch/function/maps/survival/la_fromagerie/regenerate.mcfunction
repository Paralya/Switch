
#> switch:maps/survival/la_fromagerie/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/la_fromagerie/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_la_fromagerie switch.data 1
execute if score #rg_la_fromagerie switch.data matches 1 run data modify storage switch:maps to_regenerate.la_fromagerie set value 2b
execute if score #rg_la_fromagerie switch.data matches 1 in minecraft:overworld run forceload add 4000 -8000 4009 -7901
execute if score #rg_la_fromagerie switch.data matches 1 in switch:game run forceload add 4000 -8000 4009 -7901
execute if score #rg_la_fromagerie switch.data matches 1 in minecraft:overworld run forceload add 4010 -8000 4019 -7901
execute if score #rg_la_fromagerie switch.data matches 1 in switch:game run forceload add 4010 -8000 4019 -7901
execute if score #rg_la_fromagerie switch.data matches 1 in minecraft:overworld run forceload add 4020 -8000 4029 -7901
execute if score #rg_la_fromagerie switch.data matches 1 in switch:game run forceload add 4020 -8000 4029 -7901
execute if score #rg_la_fromagerie switch.data matches 1 in minecraft:overworld run forceload add 4030 -8000 4039 -7901
execute if score #rg_la_fromagerie switch.data matches 1 in switch:game run forceload add 4030 -8000 4039 -7901
execute if score #rg_la_fromagerie switch.data matches 1 in minecraft:overworld run forceload add 4040 -8000 4049 -7901
execute if score #rg_la_fromagerie switch.data matches 1 in switch:game run forceload add 4040 -8000 4049 -7901
execute if score #rg_la_fromagerie switch.data matches 1 in minecraft:overworld run forceload add 4050 -8000 4058 -7901
execute if score #rg_la_fromagerie switch.data matches 1 in switch:game run forceload add 4050 -8000 4058 -7901
execute if score #rg_la_fromagerie switch.data matches 1 in minecraft:overworld run forceload add 4059 -8000 4068 -7901
execute if score #rg_la_fromagerie switch.data matches 1 in switch:game run forceload add 4059 -8000 4068 -7901
execute if score #rg_la_fromagerie switch.data matches 1 in minecraft:overworld run forceload add 4069 -8000 4078 -7901
execute if score #rg_la_fromagerie switch.data matches 1 in switch:game run forceload add 4069 -8000 4078 -7901
execute if score #rg_la_fromagerie switch.data matches 1 in minecraft:overworld run forceload add 4079 -8000 4088 -7901
execute if score #rg_la_fromagerie switch.data matches 1 in switch:game run forceload add 4079 -8000 4088 -7901
execute if score #rg_la_fromagerie switch.data matches 1 in minecraft:overworld run forceload add 4089 -8000 4099 -7901
execute if score #rg_la_fromagerie switch.data matches 1 in switch:game run forceload add 4089 -8000 4099 -7901

execute if score #rg_la_fromagerie switch.data matches 1 run scoreboard players set #rg_la_fromagerie_y switch.data 100
execute if score #rg_la_fromagerie switch.data matches 1 run scoreboard players set #rg_la_fromagerie_mod switch.data 0
execute if score #rg_la_fromagerie switch.data matches ..670 summon marker run function switch:maps/survival/la_fromagerie/regeneration_on_marker

execute if score #rg_la_fromagerie switch.data matches 671.. in switch:game run kill @e[type=item,x=4049,y=100,z=-7950,distance=..1000]
execute if score #rg_la_fromagerie switch.data matches 671.. run data remove storage switch:maps to_regenerate.la_fromagerie

execute if score #rg_la_fromagerie switch.data matches 671.. in minecraft:overworld run forceload remove 4000 -8000 4009 -7901
execute if score #rg_la_fromagerie switch.data matches 671.. in switch:game run forceload remove 4000 -8000 4009 -7901
execute if score #rg_la_fromagerie switch.data matches 671.. in minecraft:overworld run forceload remove 4010 -8000 4019 -7901
execute if score #rg_la_fromagerie switch.data matches 671.. in switch:game run forceload remove 4010 -8000 4019 -7901
execute if score #rg_la_fromagerie switch.data matches 671.. in minecraft:overworld run forceload remove 4020 -8000 4029 -7901
execute if score #rg_la_fromagerie switch.data matches 671.. in switch:game run forceload remove 4020 -8000 4029 -7901
execute if score #rg_la_fromagerie switch.data matches 671.. in minecraft:overworld run forceload remove 4030 -8000 4039 -7901
execute if score #rg_la_fromagerie switch.data matches 671.. in switch:game run forceload remove 4030 -8000 4039 -7901
execute if score #rg_la_fromagerie switch.data matches 671.. in minecraft:overworld run forceload remove 4040 -8000 4049 -7901
execute if score #rg_la_fromagerie switch.data matches 671.. in switch:game run forceload remove 4040 -8000 4049 -7901
execute if score #rg_la_fromagerie switch.data matches 671.. in minecraft:overworld run forceload remove 4050 -8000 4058 -7901
execute if score #rg_la_fromagerie switch.data matches 671.. in switch:game run forceload remove 4050 -8000 4058 -7901
execute if score #rg_la_fromagerie switch.data matches 671.. in minecraft:overworld run forceload remove 4059 -8000 4068 -7901
execute if score #rg_la_fromagerie switch.data matches 671.. in switch:game run forceload remove 4059 -8000 4068 -7901
execute if score #rg_la_fromagerie switch.data matches 671.. in minecraft:overworld run forceload remove 4069 -8000 4078 -7901
execute if score #rg_la_fromagerie switch.data matches 671.. in switch:game run forceload remove 4069 -8000 4078 -7901
execute if score #rg_la_fromagerie switch.data matches 671.. in minecraft:overworld run forceload remove 4079 -8000 4088 -7901
execute if score #rg_la_fromagerie switch.data matches 671.. in switch:game run forceload remove 4079 -8000 4088 -7901
execute if score #rg_la_fromagerie switch.data matches 671.. in minecraft:overworld run forceload remove 4089 -8000 4099 -7901
execute if score #rg_la_fromagerie switch.data matches 671.. in switch:game run forceload remove 4089 -8000 4099 -7901

execute if score #rg_la_fromagerie switch.data matches 671.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"La Fromagerie","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"33","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_la_fromagerie switch.data matches 671.. run function switch:engine/log_message/apply {message:"Map `La Fromagerie` just regenerated!"}

execute if score #rg_la_fromagerie switch.data matches 671.. run scoreboard players reset #rg_la_fromagerie switch.data
execute if score #rg_la_fromagerie switch.data matches 1.. run schedule function switch:maps/survival/la_fromagerie/regenerate 1t

