
#> switch:maps/survival/sky_island_tower/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/sky_island_tower/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_sky_island_tower switch.data 1
execute if score #rg_sky_island_tower switch.data matches 1 run data modify storage switch:maps to_regenerate.sky_island_tower set value 2b
execute if score #rg_sky_island_tower switch.data matches 1 in minecraft:overworld run forceload add -8000 8000 -7990 8094
execute if score #rg_sky_island_tower switch.data matches 1 in switch:game run forceload add -8000 8000 -7990 8094
execute if score #rg_sky_island_tower switch.data matches 1 in minecraft:overworld run forceload add -7989 8000 -7979 8094
execute if score #rg_sky_island_tower switch.data matches 1 in switch:game run forceload add -7989 8000 -7979 8094
execute if score #rg_sky_island_tower switch.data matches 1 in minecraft:overworld run forceload add -7978 8000 -7969 8094
execute if score #rg_sky_island_tower switch.data matches 1 in switch:game run forceload add -7978 8000 -7969 8094
execute if score #rg_sky_island_tower switch.data matches 1 in minecraft:overworld run forceload add -7968 8000 -7958 8094
execute if score #rg_sky_island_tower switch.data matches 1 in switch:game run forceload add -7968 8000 -7958 8094
execute if score #rg_sky_island_tower switch.data matches 1 in minecraft:overworld run forceload add -7957 8000 -7947 8094
execute if score #rg_sky_island_tower switch.data matches 1 in switch:game run forceload add -7957 8000 -7947 8094
execute if score #rg_sky_island_tower switch.data matches 1 in minecraft:overworld run forceload add -7946 8000 -7936 8094
execute if score #rg_sky_island_tower switch.data matches 1 in switch:game run forceload add -7946 8000 -7936 8094
execute if score #rg_sky_island_tower switch.data matches 1 in minecraft:overworld run forceload add -7935 8000 -7926 8094
execute if score #rg_sky_island_tower switch.data matches 1 in switch:game run forceload add -7935 8000 -7926 8094
execute if score #rg_sky_island_tower switch.data matches 1 in minecraft:overworld run forceload add -7925 8000 -7915 8094
execute if score #rg_sky_island_tower switch.data matches 1 in switch:game run forceload add -7925 8000 -7915 8094
execute if score #rg_sky_island_tower switch.data matches 1 in minecraft:overworld run forceload add -7914 8000 -7903 8094
execute if score #rg_sky_island_tower switch.data matches 1 in switch:game run forceload add -7914 8000 -7903 8094

execute if score #rg_sky_island_tower switch.data matches 1 run scoreboard players set #rg_sky_island_tower_y switch.data 100
execute if score #rg_sky_island_tower switch.data matches 1 run scoreboard players set #rg_sky_island_tower_mod switch.data 0
execute if score #rg_sky_island_tower switch.data matches ..1305 summon marker run function switch:maps/survival/sky_island_tower/regeneration_on_marker

execute if score #rg_sky_island_tower switch.data matches 1306.. in switch:game run kill @e[type=item,x=-7951,y=100,z=8047,distance=..1000]
execute if score #rg_sky_island_tower switch.data matches 1306.. run data remove storage switch:maps to_regenerate.sky_island_tower

execute if score #rg_sky_island_tower switch.data matches 1306.. in minecraft:overworld run forceload remove -8000 8000 -7990 8094
execute if score #rg_sky_island_tower switch.data matches 1306.. in switch:game run forceload remove -8000 8000 -7990 8094
execute if score #rg_sky_island_tower switch.data matches 1306.. in minecraft:overworld run forceload remove -7989 8000 -7979 8094
execute if score #rg_sky_island_tower switch.data matches 1306.. in switch:game run forceload remove -7989 8000 -7979 8094
execute if score #rg_sky_island_tower switch.data matches 1306.. in minecraft:overworld run forceload remove -7978 8000 -7969 8094
execute if score #rg_sky_island_tower switch.data matches 1306.. in switch:game run forceload remove -7978 8000 -7969 8094
execute if score #rg_sky_island_tower switch.data matches 1306.. in minecraft:overworld run forceload remove -7968 8000 -7958 8094
execute if score #rg_sky_island_tower switch.data matches 1306.. in switch:game run forceload remove -7968 8000 -7958 8094
execute if score #rg_sky_island_tower switch.data matches 1306.. in minecraft:overworld run forceload remove -7957 8000 -7947 8094
execute if score #rg_sky_island_tower switch.data matches 1306.. in switch:game run forceload remove -7957 8000 -7947 8094
execute if score #rg_sky_island_tower switch.data matches 1306.. in minecraft:overworld run forceload remove -7946 8000 -7936 8094
execute if score #rg_sky_island_tower switch.data matches 1306.. in switch:game run forceload remove -7946 8000 -7936 8094
execute if score #rg_sky_island_tower switch.data matches 1306.. in minecraft:overworld run forceload remove -7935 8000 -7926 8094
execute if score #rg_sky_island_tower switch.data matches 1306.. in switch:game run forceload remove -7935 8000 -7926 8094
execute if score #rg_sky_island_tower switch.data matches 1306.. in minecraft:overworld run forceload remove -7925 8000 -7915 8094
execute if score #rg_sky_island_tower switch.data matches 1306.. in switch:game run forceload remove -7925 8000 -7915 8094
execute if score #rg_sky_island_tower switch.data matches 1306.. in minecraft:overworld run forceload remove -7914 8000 -7903 8094
execute if score #rg_sky_island_tower switch.data matches 1306.. in switch:game run forceload remove -7914 8000 -7903 8094

execute if score #rg_sky_island_tower switch.data matches 1306.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Sky Island Tower","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"1","color":"#FFA600"},{"text":"m","color":"#FFE60A"},{"text":"05","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_sky_island_tower switch.data matches 1306.. run function switch:engine/log_message/apply {message:"Map `Sky Island Tower` just regenerated!"}

execute if score #rg_sky_island_tower switch.data matches 1306.. run scoreboard players reset #rg_sky_island_tower switch.data
execute if score #rg_sky_island_tower switch.data matches 1.. run schedule function switch:maps/survival/sky_island_tower/regenerate 1t

