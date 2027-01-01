
#> switch:maps/survival/old_japan_apocalypse/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/old_japan_apocalypse/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_old_japan_apocalypse switch.data 1
execute if score #rg_old_japan_apocalypse switch.data matches 1 run data modify storage switch:maps to_regenerate.old_japan_apocalypse set value 2b
execute if score #rg_old_japan_apocalypse switch.data matches 1 in minecraft:overworld run forceload add 4000 10000 4009 10102
execute if score #rg_old_japan_apocalypse switch.data matches 1 in switch:game run forceload add 4000 10000 4009 10102
execute if score #rg_old_japan_apocalypse switch.data matches 1 in minecraft:overworld run forceload add 4010 10000 4019 10102
execute if score #rg_old_japan_apocalypse switch.data matches 1 in switch:game run forceload add 4010 10000 4019 10102
execute if score #rg_old_japan_apocalypse switch.data matches 1 in minecraft:overworld run forceload add 4020 10000 4030 10102
execute if score #rg_old_japan_apocalypse switch.data matches 1 in switch:game run forceload add 4020 10000 4030 10102
execute if score #rg_old_japan_apocalypse switch.data matches 1 in minecraft:overworld run forceload add 4031 10000 4040 10102
execute if score #rg_old_japan_apocalypse switch.data matches 1 in switch:game run forceload add 4031 10000 4040 10102
execute if score #rg_old_japan_apocalypse switch.data matches 1 in minecraft:overworld run forceload add 4041 10000 4050 10102
execute if score #rg_old_japan_apocalypse switch.data matches 1 in switch:game run forceload add 4041 10000 4050 10102
execute if score #rg_old_japan_apocalypse switch.data matches 1 in minecraft:overworld run forceload add 4051 10000 4060 10102
execute if score #rg_old_japan_apocalypse switch.data matches 1 in switch:game run forceload add 4051 10000 4060 10102
execute if score #rg_old_japan_apocalypse switch.data matches 1 in minecraft:overworld run forceload add 4061 10000 4070 10102
execute if score #rg_old_japan_apocalypse switch.data matches 1 in switch:game run forceload add 4061 10000 4070 10102
execute if score #rg_old_japan_apocalypse switch.data matches 1 in minecraft:overworld run forceload add 4071 10000 4081 10102
execute if score #rg_old_japan_apocalypse switch.data matches 1 in switch:game run forceload add 4071 10000 4081 10102
execute if score #rg_old_japan_apocalypse switch.data matches 1 in minecraft:overworld run forceload add 4082 10000 4091 10102
execute if score #rg_old_japan_apocalypse switch.data matches 1 in switch:game run forceload add 4082 10000 4091 10102
execute if score #rg_old_japan_apocalypse switch.data matches 1 in minecraft:overworld run forceload add 4092 10000 4102 10102
execute if score #rg_old_japan_apocalypse switch.data matches 1 in switch:game run forceload add 4092 10000 4102 10102

execute if score #rg_old_japan_apocalypse switch.data matches 1 run scoreboard players set #rg_old_japan_apocalypse_y switch.data 100
execute if score #rg_old_japan_apocalypse switch.data matches 1 run scoreboard players set #rg_old_japan_apocalypse_mod switch.data 0
execute if score #rg_old_japan_apocalypse switch.data matches ..530 summon marker run function switch:maps/survival/old_japan_apocalypse/regeneration_on_marker

execute if score #rg_old_japan_apocalypse switch.data matches 531.. in switch:game run kill @e[type=item,x=4051,y=100,z=10051,distance=..1000]
execute if score #rg_old_japan_apocalypse switch.data matches 531.. run data remove storage switch:maps to_regenerate.old_japan_apocalypse

execute if score #rg_old_japan_apocalypse switch.data matches 531.. in minecraft:overworld run forceload remove 4000 10000 4009 10102
execute if score #rg_old_japan_apocalypse switch.data matches 531.. in switch:game run forceload remove 4000 10000 4009 10102
execute if score #rg_old_japan_apocalypse switch.data matches 531.. in minecraft:overworld run forceload remove 4010 10000 4019 10102
execute if score #rg_old_japan_apocalypse switch.data matches 531.. in switch:game run forceload remove 4010 10000 4019 10102
execute if score #rg_old_japan_apocalypse switch.data matches 531.. in minecraft:overworld run forceload remove 4020 10000 4030 10102
execute if score #rg_old_japan_apocalypse switch.data matches 531.. in switch:game run forceload remove 4020 10000 4030 10102
execute if score #rg_old_japan_apocalypse switch.data matches 531.. in minecraft:overworld run forceload remove 4031 10000 4040 10102
execute if score #rg_old_japan_apocalypse switch.data matches 531.. in switch:game run forceload remove 4031 10000 4040 10102
execute if score #rg_old_japan_apocalypse switch.data matches 531.. in minecraft:overworld run forceload remove 4041 10000 4050 10102
execute if score #rg_old_japan_apocalypse switch.data matches 531.. in switch:game run forceload remove 4041 10000 4050 10102
execute if score #rg_old_japan_apocalypse switch.data matches 531.. in minecraft:overworld run forceload remove 4051 10000 4060 10102
execute if score #rg_old_japan_apocalypse switch.data matches 531.. in switch:game run forceload remove 4051 10000 4060 10102
execute if score #rg_old_japan_apocalypse switch.data matches 531.. in minecraft:overworld run forceload remove 4061 10000 4070 10102
execute if score #rg_old_japan_apocalypse switch.data matches 531.. in switch:game run forceload remove 4061 10000 4070 10102
execute if score #rg_old_japan_apocalypse switch.data matches 531.. in minecraft:overworld run forceload remove 4071 10000 4081 10102
execute if score #rg_old_japan_apocalypse switch.data matches 531.. in switch:game run forceload remove 4071 10000 4081 10102
execute if score #rg_old_japan_apocalypse switch.data matches 531.. in minecraft:overworld run forceload remove 4082 10000 4091 10102
execute if score #rg_old_japan_apocalypse switch.data matches 531.. in switch:game run forceload remove 4082 10000 4091 10102
execute if score #rg_old_japan_apocalypse switch.data matches 531.. in minecraft:overworld run forceload remove 4092 10000 4102 10102
execute if score #rg_old_japan_apocalypse switch.data matches 531.. in switch:game run forceload remove 4092 10000 4102 10102

execute if score #rg_old_japan_apocalypse switch.data matches 531.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Old Japan Apocalypse","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"26","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_old_japan_apocalypse switch.data matches 531.. run function switch:engine/log_message/apply {message:"Map `Old Japan Apocalypse` just regenerated!"}

execute if score #rg_old_japan_apocalypse switch.data matches 531.. run scoreboard players reset #rg_old_japan_apocalypse switch.data
execute if score #rg_old_japan_apocalypse switch.data matches 1.. run schedule function switch:maps/survival/old_japan_apocalypse/regenerate 1t

