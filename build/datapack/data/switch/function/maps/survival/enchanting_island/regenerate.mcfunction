
#> switch:maps/survival/enchanting_island/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/enchanting_island/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_enchanting_island switch.data 1
execute if score #rg_enchanting_island switch.data matches 1 run data modify storage switch:maps to_regenerate.enchanting_island set value 2b
execute if score #rg_enchanting_island switch.data matches 1 in minecraft:overworld run forceload add 4000 -4000 4009 -3940
execute if score #rg_enchanting_island switch.data matches 1 in switch:game run forceload add 4000 -4000 4009 -3940
execute if score #rg_enchanting_island switch.data matches 1 in minecraft:overworld run forceload add 4010 -4000 4019 -3940
execute if score #rg_enchanting_island switch.data matches 1 in switch:game run forceload add 4010 -4000 4019 -3940
execute if score #rg_enchanting_island switch.data matches 1 in minecraft:overworld run forceload add 4020 -4000 4029 -3940
execute if score #rg_enchanting_island switch.data matches 1 in switch:game run forceload add 4020 -4000 4029 -3940
execute if score #rg_enchanting_island switch.data matches 1 in minecraft:overworld run forceload add 4030 -4000 4039 -3940
execute if score #rg_enchanting_island switch.data matches 1 in switch:game run forceload add 4030 -4000 4039 -3940
execute if score #rg_enchanting_island switch.data matches 1 in minecraft:overworld run forceload add 4040 -4000 4049 -3940
execute if score #rg_enchanting_island switch.data matches 1 in switch:game run forceload add 4040 -4000 4049 -3940
execute if score #rg_enchanting_island switch.data matches 1 in minecraft:overworld run forceload add 4050 -4000 4060 -3940
execute if score #rg_enchanting_island switch.data matches 1 in switch:game run forceload add 4050 -4000 4060 -3940

execute if score #rg_enchanting_island switch.data matches 1 run scoreboard players set #rg_enchanting_island_y switch.data 100
execute if score #rg_enchanting_island switch.data matches 1 run scoreboard players set #rg_enchanting_island_mod switch.data 0
execute if score #rg_enchanting_island switch.data matches ..300 summon marker run function switch:maps/survival/enchanting_island/regeneration_on_marker

execute if score #rg_enchanting_island switch.data matches 301.. in switch:game run kill @e[type=item,x=4030,y=100,z=-3970,distance=..1000]
execute if score #rg_enchanting_island switch.data matches 301.. run data remove storage switch:maps to_regenerate.enchanting_island

execute if score #rg_enchanting_island switch.data matches 301.. in minecraft:overworld run forceload remove 4000 -4000 4009 -3940
execute if score #rg_enchanting_island switch.data matches 301.. in switch:game run forceload remove 4000 -4000 4009 -3940
execute if score #rg_enchanting_island switch.data matches 301.. in minecraft:overworld run forceload remove 4010 -4000 4019 -3940
execute if score #rg_enchanting_island switch.data matches 301.. in switch:game run forceload remove 4010 -4000 4019 -3940
execute if score #rg_enchanting_island switch.data matches 301.. in minecraft:overworld run forceload remove 4020 -4000 4029 -3940
execute if score #rg_enchanting_island switch.data matches 301.. in switch:game run forceload remove 4020 -4000 4029 -3940
execute if score #rg_enchanting_island switch.data matches 301.. in minecraft:overworld run forceload remove 4030 -4000 4039 -3940
execute if score #rg_enchanting_island switch.data matches 301.. in switch:game run forceload remove 4030 -4000 4039 -3940
execute if score #rg_enchanting_island switch.data matches 301.. in minecraft:overworld run forceload remove 4040 -4000 4049 -3940
execute if score #rg_enchanting_island switch.data matches 301.. in switch:game run forceload remove 4040 -4000 4049 -3940
execute if score #rg_enchanting_island switch.data matches 301.. in minecraft:overworld run forceload remove 4050 -4000 4060 -3940
execute if score #rg_enchanting_island switch.data matches 301.. in switch:game run forceload remove 4050 -4000 4060 -3940

execute if score #rg_enchanting_island switch.data matches 301.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Enchanting Island","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"15","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_enchanting_island switch.data matches 301.. run function switch:engine/log_message/apply {message:"Map `Enchanting Island` just regenerated!"}

execute if score #rg_enchanting_island switch.data matches 301.. run scoreboard players reset #rg_enchanting_island switch.data
execute if score #rg_enchanting_island switch.data matches 1.. run schedule function switch:maps/survival/enchanting_island/regenerate 1t

