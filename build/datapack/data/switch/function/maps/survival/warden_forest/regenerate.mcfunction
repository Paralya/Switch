
#> switch:maps/survival/warden_forest/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/warden_forest/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_warden_forest switch.data 1
execute if score #rg_warden_forest switch.data matches 1 run data modify storage switch:maps to_regenerate.warden_forest set value 2b
execute if score #rg_warden_forest switch.data matches 1 in minecraft:overworld run forceload add 4013 2013 4021 2145
execute if score #rg_warden_forest switch.data matches 1 in switch:game run forceload add 4013 2013 4021 2145
execute if score #rg_warden_forest switch.data matches 1 in minecraft:overworld run forceload add 4022 2013 4031 2145
execute if score #rg_warden_forest switch.data matches 1 in switch:game run forceload add 4022 2013 4031 2145
execute if score #rg_warden_forest switch.data matches 1 in minecraft:overworld run forceload add 4032 2013 4040 2145
execute if score #rg_warden_forest switch.data matches 1 in switch:game run forceload add 4032 2013 4040 2145
execute if score #rg_warden_forest switch.data matches 1 in minecraft:overworld run forceload add 4041 2013 4050 2145
execute if score #rg_warden_forest switch.data matches 1 in switch:game run forceload add 4041 2013 4050 2145
execute if score #rg_warden_forest switch.data matches 1 in minecraft:overworld run forceload add 4051 2013 4059 2145
execute if score #rg_warden_forest switch.data matches 1 in switch:game run forceload add 4051 2013 4059 2145
execute if score #rg_warden_forest switch.data matches 1 in minecraft:overworld run forceload add 4060 2013 4069 2145
execute if score #rg_warden_forest switch.data matches 1 in switch:game run forceload add 4060 2013 4069 2145
execute if score #rg_warden_forest switch.data matches 1 in minecraft:overworld run forceload add 4070 2013 4078 2145
execute if score #rg_warden_forest switch.data matches 1 in switch:game run forceload add 4070 2013 4078 2145
execute if score #rg_warden_forest switch.data matches 1 in minecraft:overworld run forceload add 4079 2013 4087 2145
execute if score #rg_warden_forest switch.data matches 1 in switch:game run forceload add 4079 2013 4087 2145
execute if score #rg_warden_forest switch.data matches 1 in minecraft:overworld run forceload add 4088 2013 4097 2145
execute if score #rg_warden_forest switch.data matches 1 in switch:game run forceload add 4088 2013 4097 2145
execute if score #rg_warden_forest switch.data matches 1 in minecraft:overworld run forceload add 4098 2013 4106 2145
execute if score #rg_warden_forest switch.data matches 1 in switch:game run forceload add 4098 2013 4106 2145
execute if score #rg_warden_forest switch.data matches 1 in minecraft:overworld run forceload add 4107 2013 4116 2145
execute if score #rg_warden_forest switch.data matches 1 in switch:game run forceload add 4107 2013 4116 2145
execute if score #rg_warden_forest switch.data matches 1 in minecraft:overworld run forceload add 4117 2013 4125 2145
execute if score #rg_warden_forest switch.data matches 1 in switch:game run forceload add 4117 2013 4125 2145
execute if score #rg_warden_forest switch.data matches 1 in minecraft:overworld run forceload add 4126 2013 4135 2145
execute if score #rg_warden_forest switch.data matches 1 in switch:game run forceload add 4126 2013 4135 2145
execute if score #rg_warden_forest switch.data matches 1 in minecraft:overworld run forceload add 4136 2013 4145 2145
execute if score #rg_warden_forest switch.data matches 1 in switch:game run forceload add 4136 2013 4145 2145

execute if score #rg_warden_forest switch.data matches 1 run scoreboard players set #rg_warden_forest_y switch.data 100
execute if score #rg_warden_forest switch.data matches 1 run scoreboard players set #rg_warden_forest_mod switch.data 0
execute if score #rg_warden_forest switch.data matches ..280 summon marker run function switch:maps/survival/warden_forest/regeneration_on_marker

execute if score #rg_warden_forest switch.data matches 281.. in switch:game run kill @e[type=item,x=4079,y=100,z=2079,distance=..1000]
execute if score #rg_warden_forest switch.data matches 281.. run data remove storage switch:maps to_regenerate.warden_forest

execute if score #rg_warden_forest switch.data matches 281.. in minecraft:overworld run forceload remove 4013 2013 4021 2145
execute if score #rg_warden_forest switch.data matches 281.. in switch:game run forceload remove 4013 2013 4021 2145
execute if score #rg_warden_forest switch.data matches 281.. in minecraft:overworld run forceload remove 4022 2013 4031 2145
execute if score #rg_warden_forest switch.data matches 281.. in switch:game run forceload remove 4022 2013 4031 2145
execute if score #rg_warden_forest switch.data matches 281.. in minecraft:overworld run forceload remove 4032 2013 4040 2145
execute if score #rg_warden_forest switch.data matches 281.. in switch:game run forceload remove 4032 2013 4040 2145
execute if score #rg_warden_forest switch.data matches 281.. in minecraft:overworld run forceload remove 4041 2013 4050 2145
execute if score #rg_warden_forest switch.data matches 281.. in switch:game run forceload remove 4041 2013 4050 2145
execute if score #rg_warden_forest switch.data matches 281.. in minecraft:overworld run forceload remove 4051 2013 4059 2145
execute if score #rg_warden_forest switch.data matches 281.. in switch:game run forceload remove 4051 2013 4059 2145
execute if score #rg_warden_forest switch.data matches 281.. in minecraft:overworld run forceload remove 4060 2013 4069 2145
execute if score #rg_warden_forest switch.data matches 281.. in switch:game run forceload remove 4060 2013 4069 2145
execute if score #rg_warden_forest switch.data matches 281.. in minecraft:overworld run forceload remove 4070 2013 4078 2145
execute if score #rg_warden_forest switch.data matches 281.. in switch:game run forceload remove 4070 2013 4078 2145
execute if score #rg_warden_forest switch.data matches 281.. in minecraft:overworld run forceload remove 4079 2013 4087 2145
execute if score #rg_warden_forest switch.data matches 281.. in switch:game run forceload remove 4079 2013 4087 2145
execute if score #rg_warden_forest switch.data matches 281.. in minecraft:overworld run forceload remove 4088 2013 4097 2145
execute if score #rg_warden_forest switch.data matches 281.. in switch:game run forceload remove 4088 2013 4097 2145
execute if score #rg_warden_forest switch.data matches 281.. in minecraft:overworld run forceload remove 4098 2013 4106 2145
execute if score #rg_warden_forest switch.data matches 281.. in switch:game run forceload remove 4098 2013 4106 2145
execute if score #rg_warden_forest switch.data matches 281.. in minecraft:overworld run forceload remove 4107 2013 4116 2145
execute if score #rg_warden_forest switch.data matches 281.. in switch:game run forceload remove 4107 2013 4116 2145
execute if score #rg_warden_forest switch.data matches 281.. in minecraft:overworld run forceload remove 4117 2013 4125 2145
execute if score #rg_warden_forest switch.data matches 281.. in switch:game run forceload remove 4117 2013 4125 2145
execute if score #rg_warden_forest switch.data matches 281.. in minecraft:overworld run forceload remove 4126 2013 4135 2145
execute if score #rg_warden_forest switch.data matches 281.. in switch:game run forceload remove 4126 2013 4135 2145
execute if score #rg_warden_forest switch.data matches 281.. in minecraft:overworld run forceload remove 4136 2013 4145 2145
execute if score #rg_warden_forest switch.data matches 281.. in switch:game run forceload remove 4136 2013 4145 2145

execute if score #rg_warden_forest switch.data matches 281.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Warden Forest","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"14","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_warden_forest switch.data matches 281.. run function switch:engine/log_message/apply {message:"Map `Warden Forest` just regenerated!"}

execute if score #rg_warden_forest switch.data matches 281.. run scoreboard players reset #rg_warden_forest switch.data
execute if score #rg_warden_forest switch.data matches 1.. run schedule function switch:maps/survival/warden_forest/regenerate 1t

