
#> switch:maps/survival/old_japan/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/old_japan/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_old_japan switch.data 1
execute if score #rg_old_japan switch.data matches 1 run data modify storage switch:maps to_regenerate.old_japan set value 2b
execute if score #rg_old_japan switch.data matches 1 in minecraft:overworld run forceload add -6000 2000 -5991 2100
execute if score #rg_old_japan switch.data matches 1 in switch:game run forceload add -6000 2000 -5991 2100
execute if score #rg_old_japan switch.data matches 1 in minecraft:overworld run forceload add -5990 2000 -5981 2100
execute if score #rg_old_japan switch.data matches 1 in switch:game run forceload add -5990 2000 -5981 2100
execute if score #rg_old_japan switch.data matches 1 in minecraft:overworld run forceload add -5980 2000 -5971 2100
execute if score #rg_old_japan switch.data matches 1 in switch:game run forceload add -5980 2000 -5971 2100
execute if score #rg_old_japan switch.data matches 1 in minecraft:overworld run forceload add -5970 2000 -5961 2100
execute if score #rg_old_japan switch.data matches 1 in switch:game run forceload add -5970 2000 -5961 2100
execute if score #rg_old_japan switch.data matches 1 in minecraft:overworld run forceload add -5960 2000 -5951 2100
execute if score #rg_old_japan switch.data matches 1 in switch:game run forceload add -5960 2000 -5951 2100
execute if score #rg_old_japan switch.data matches 1 in minecraft:overworld run forceload add -5950 2000 -5941 2100
execute if score #rg_old_japan switch.data matches 1 in switch:game run forceload add -5950 2000 -5941 2100
execute if score #rg_old_japan switch.data matches 1 in minecraft:overworld run forceload add -5940 2000 -5931 2100
execute if score #rg_old_japan switch.data matches 1 in switch:game run forceload add -5940 2000 -5931 2100
execute if score #rg_old_japan switch.data matches 1 in minecraft:overworld run forceload add -5930 2000 -5921 2100
execute if score #rg_old_japan switch.data matches 1 in switch:game run forceload add -5930 2000 -5921 2100
execute if score #rg_old_japan switch.data matches 1 in minecraft:overworld run forceload add -5920 2000 -5911 2100
execute if score #rg_old_japan switch.data matches 1 in switch:game run forceload add -5920 2000 -5911 2100
execute if score #rg_old_japan switch.data matches 1 in minecraft:overworld run forceload add -5910 2000 -5900 2100
execute if score #rg_old_japan switch.data matches 1 in switch:game run forceload add -5910 2000 -5900 2100

execute if score #rg_old_japan switch.data matches 1 run scoreboard players set #rg_old_japan_y switch.data 100
execute if score #rg_old_japan switch.data matches 1 run scoreboard players set #rg_old_japan_mod switch.data 0
execute if score #rg_old_japan switch.data matches ..520 summon marker run function switch:maps/survival/old_japan/regeneration_on_marker

execute if score #rg_old_japan switch.data matches 521.. in switch:game run kill @e[type=item,x=-5950,y=100,z=2050,distance=..1000]
execute if score #rg_old_japan switch.data matches 521.. run data remove storage switch:maps to_regenerate.old_japan

execute if score #rg_old_japan switch.data matches 521.. in minecraft:overworld run forceload remove -6000 2000 -5991 2100
execute if score #rg_old_japan switch.data matches 521.. in switch:game run forceload remove -6000 2000 -5991 2100
execute if score #rg_old_japan switch.data matches 521.. in minecraft:overworld run forceload remove -5990 2000 -5981 2100
execute if score #rg_old_japan switch.data matches 521.. in switch:game run forceload remove -5990 2000 -5981 2100
execute if score #rg_old_japan switch.data matches 521.. in minecraft:overworld run forceload remove -5980 2000 -5971 2100
execute if score #rg_old_japan switch.data matches 521.. in switch:game run forceload remove -5980 2000 -5971 2100
execute if score #rg_old_japan switch.data matches 521.. in minecraft:overworld run forceload remove -5970 2000 -5961 2100
execute if score #rg_old_japan switch.data matches 521.. in switch:game run forceload remove -5970 2000 -5961 2100
execute if score #rg_old_japan switch.data matches 521.. in minecraft:overworld run forceload remove -5960 2000 -5951 2100
execute if score #rg_old_japan switch.data matches 521.. in switch:game run forceload remove -5960 2000 -5951 2100
execute if score #rg_old_japan switch.data matches 521.. in minecraft:overworld run forceload remove -5950 2000 -5941 2100
execute if score #rg_old_japan switch.data matches 521.. in switch:game run forceload remove -5950 2000 -5941 2100
execute if score #rg_old_japan switch.data matches 521.. in minecraft:overworld run forceload remove -5940 2000 -5931 2100
execute if score #rg_old_japan switch.data matches 521.. in switch:game run forceload remove -5940 2000 -5931 2100
execute if score #rg_old_japan switch.data matches 521.. in minecraft:overworld run forceload remove -5930 2000 -5921 2100
execute if score #rg_old_japan switch.data matches 521.. in switch:game run forceload remove -5930 2000 -5921 2100
execute if score #rg_old_japan switch.data matches 521.. in minecraft:overworld run forceload remove -5920 2000 -5911 2100
execute if score #rg_old_japan switch.data matches 521.. in switch:game run forceload remove -5920 2000 -5911 2100
execute if score #rg_old_japan switch.data matches 521.. in minecraft:overworld run forceload remove -5910 2000 -5900 2100
execute if score #rg_old_japan switch.data matches 521.. in switch:game run forceload remove -5910 2000 -5900 2100

execute if score #rg_old_japan switch.data matches 521.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Old Japan","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"26","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_old_japan switch.data matches 521.. run function switch:engine/log_message/apply {message:"Map `Old Japan` just regenerated!"}

execute if score #rg_old_japan switch.data matches 521.. run scoreboard players reset #rg_old_japan switch.data
execute if score #rg_old_japan switch.data matches 1.. run schedule function switch:maps/survival/old_japan/regenerate 1t

