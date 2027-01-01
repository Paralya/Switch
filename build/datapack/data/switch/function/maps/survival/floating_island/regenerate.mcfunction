
#> switch:maps/survival/floating_island/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/floating_island/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_floating_island switch.data 1
execute if score #rg_floating_island switch.data matches 1 run data modify storage switch:maps to_regenerate.floating_island set value 2b
execute if score #rg_floating_island switch.data matches 1 in minecraft:overworld run forceload add -8000 0 -7990 76
execute if score #rg_floating_island switch.data matches 1 in switch:game run forceload add -8000 0 -7990 76
execute if score #rg_floating_island switch.data matches 1 in minecraft:overworld run forceload add -7989 0 -7979 76
execute if score #rg_floating_island switch.data matches 1 in switch:game run forceload add -7989 0 -7979 76
execute if score #rg_floating_island switch.data matches 1 in minecraft:overworld run forceload add -7978 0 -7968 76
execute if score #rg_floating_island switch.data matches 1 in switch:game run forceload add -7978 0 -7968 76
execute if score #rg_floating_island switch.data matches 1 in minecraft:overworld run forceload add -7967 0 -7958 76
execute if score #rg_floating_island switch.data matches 1 in switch:game run forceload add -7967 0 -7958 76
execute if score #rg_floating_island switch.data matches 1 in minecraft:overworld run forceload add -7957 0 -7947 76
execute if score #rg_floating_island switch.data matches 1 in switch:game run forceload add -7957 0 -7947 76
execute if score #rg_floating_island switch.data matches 1 in minecraft:overworld run forceload add -7946 0 -7936 76
execute if score #rg_floating_island switch.data matches 1 in switch:game run forceload add -7946 0 -7936 76
execute if score #rg_floating_island switch.data matches 1 in minecraft:overworld run forceload add -7935 0 -7924 76
execute if score #rg_floating_island switch.data matches 1 in switch:game run forceload add -7935 0 -7924 76

execute if score #rg_floating_island switch.data matches 1 run scoreboard players set #rg_floating_island_y switch.data 100
execute if score #rg_floating_island switch.data matches 1 run scoreboard players set #rg_floating_island_mod switch.data 0
execute if score #rg_floating_island switch.data matches ..700 summon marker run function switch:maps/survival/floating_island/regeneration_on_marker

execute if score #rg_floating_island switch.data matches 701.. in switch:game run kill @e[type=item,x=-7962,y=100,z=38,distance=..1000]
execute if score #rg_floating_island switch.data matches 701.. run data remove storage switch:maps to_regenerate.floating_island

execute if score #rg_floating_island switch.data matches 701.. in minecraft:overworld run forceload remove -8000 0 -7990 76
execute if score #rg_floating_island switch.data matches 701.. in switch:game run forceload remove -8000 0 -7990 76
execute if score #rg_floating_island switch.data matches 701.. in minecraft:overworld run forceload remove -7989 0 -7979 76
execute if score #rg_floating_island switch.data matches 701.. in switch:game run forceload remove -7989 0 -7979 76
execute if score #rg_floating_island switch.data matches 701.. in minecraft:overworld run forceload remove -7978 0 -7968 76
execute if score #rg_floating_island switch.data matches 701.. in switch:game run forceload remove -7978 0 -7968 76
execute if score #rg_floating_island switch.data matches 701.. in minecraft:overworld run forceload remove -7967 0 -7958 76
execute if score #rg_floating_island switch.data matches 701.. in switch:game run forceload remove -7967 0 -7958 76
execute if score #rg_floating_island switch.data matches 701.. in minecraft:overworld run forceload remove -7957 0 -7947 76
execute if score #rg_floating_island switch.data matches 701.. in switch:game run forceload remove -7957 0 -7947 76
execute if score #rg_floating_island switch.data matches 701.. in minecraft:overworld run forceload remove -7946 0 -7936 76
execute if score #rg_floating_island switch.data matches 701.. in switch:game run forceload remove -7946 0 -7936 76
execute if score #rg_floating_island switch.data matches 701.. in minecraft:overworld run forceload remove -7935 0 -7924 76
execute if score #rg_floating_island switch.data matches 701.. in switch:game run forceload remove -7935 0 -7924 76

execute if score #rg_floating_island switch.data matches 701.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Floating Island","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"35","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_floating_island switch.data matches 701.. run function switch:engine/log_message/apply {message:"Map `Floating Island` just regenerated!"}

execute if score #rg_floating_island switch.data matches 701.. run scoreboard players reset #rg_floating_island switch.data
execute if score #rg_floating_island switch.data matches 1.. run schedule function switch:maps/survival/floating_island/regenerate 1t

