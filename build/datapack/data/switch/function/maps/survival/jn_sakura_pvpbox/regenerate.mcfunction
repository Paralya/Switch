
#> switch:maps/survival/jn_sakura_pvpbox/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/jn_sakura_pvpbox/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_jn_sakura_pvpbox switch.data 1
execute if score #rg_jn_sakura_pvpbox switch.data matches 1 run data modify storage switch:maps to_regenerate.jn_sakura_pvpbox set value 2b
execute if score #rg_jn_sakura_pvpbox switch.data matches 1 in minecraft:overworld run forceload add -6000 10000 -5991 10100
execute if score #rg_jn_sakura_pvpbox switch.data matches 1 in switch:game run forceload add -6000 10000 -5991 10100
execute if score #rg_jn_sakura_pvpbox switch.data matches 1 in minecraft:overworld run forceload add -5990 10000 -5981 10100
execute if score #rg_jn_sakura_pvpbox switch.data matches 1 in switch:game run forceload add -5990 10000 -5981 10100
execute if score #rg_jn_sakura_pvpbox switch.data matches 1 in minecraft:overworld run forceload add -5980 10000 -5971 10100
execute if score #rg_jn_sakura_pvpbox switch.data matches 1 in switch:game run forceload add -5980 10000 -5971 10100
execute if score #rg_jn_sakura_pvpbox switch.data matches 1 in minecraft:overworld run forceload add -5970 10000 -5961 10100
execute if score #rg_jn_sakura_pvpbox switch.data matches 1 in switch:game run forceload add -5970 10000 -5961 10100
execute if score #rg_jn_sakura_pvpbox switch.data matches 1 in minecraft:overworld run forceload add -5960 10000 -5951 10100
execute if score #rg_jn_sakura_pvpbox switch.data matches 1 in switch:game run forceload add -5960 10000 -5951 10100
execute if score #rg_jn_sakura_pvpbox switch.data matches 1 in minecraft:overworld run forceload add -5950 10000 -5941 10100
execute if score #rg_jn_sakura_pvpbox switch.data matches 1 in switch:game run forceload add -5950 10000 -5941 10100
execute if score #rg_jn_sakura_pvpbox switch.data matches 1 in minecraft:overworld run forceload add -5940 10000 -5931 10100
execute if score #rg_jn_sakura_pvpbox switch.data matches 1 in switch:game run forceload add -5940 10000 -5931 10100
execute if score #rg_jn_sakura_pvpbox switch.data matches 1 in minecraft:overworld run forceload add -5930 10000 -5921 10100
execute if score #rg_jn_sakura_pvpbox switch.data matches 1 in switch:game run forceload add -5930 10000 -5921 10100
execute if score #rg_jn_sakura_pvpbox switch.data matches 1 in minecraft:overworld run forceload add -5920 10000 -5911 10100
execute if score #rg_jn_sakura_pvpbox switch.data matches 1 in switch:game run forceload add -5920 10000 -5911 10100
execute if score #rg_jn_sakura_pvpbox switch.data matches 1 in minecraft:overworld run forceload add -5910 10000 -5900 10100
execute if score #rg_jn_sakura_pvpbox switch.data matches 1 in switch:game run forceload add -5910 10000 -5900 10100

execute if score #rg_jn_sakura_pvpbox switch.data matches 1 run scoreboard players set #rg_jn_sakura_pvpbox_y switch.data 100
execute if score #rg_jn_sakura_pvpbox switch.data matches 1 run scoreboard players set #rg_jn_sakura_pvpbox_mod switch.data 0
execute if score #rg_jn_sakura_pvpbox switch.data matches ..390 summon marker run function switch:maps/survival/jn_sakura_pvpbox/regeneration_on_marker

execute if score #rg_jn_sakura_pvpbox switch.data matches 391.. in switch:game run kill @e[type=item,x=-5950,y=100,z=10050,distance=..1000]
execute if score #rg_jn_sakura_pvpbox switch.data matches 391.. run data remove storage switch:maps to_regenerate.jn_sakura_pvpbox

execute if score #rg_jn_sakura_pvpbox switch.data matches 391.. in minecraft:overworld run forceload remove -6000 10000 -5991 10100
execute if score #rg_jn_sakura_pvpbox switch.data matches 391.. in switch:game run forceload remove -6000 10000 -5991 10100
execute if score #rg_jn_sakura_pvpbox switch.data matches 391.. in minecraft:overworld run forceload remove -5990 10000 -5981 10100
execute if score #rg_jn_sakura_pvpbox switch.data matches 391.. in switch:game run forceload remove -5990 10000 -5981 10100
execute if score #rg_jn_sakura_pvpbox switch.data matches 391.. in minecraft:overworld run forceload remove -5980 10000 -5971 10100
execute if score #rg_jn_sakura_pvpbox switch.data matches 391.. in switch:game run forceload remove -5980 10000 -5971 10100
execute if score #rg_jn_sakura_pvpbox switch.data matches 391.. in minecraft:overworld run forceload remove -5970 10000 -5961 10100
execute if score #rg_jn_sakura_pvpbox switch.data matches 391.. in switch:game run forceload remove -5970 10000 -5961 10100
execute if score #rg_jn_sakura_pvpbox switch.data matches 391.. in minecraft:overworld run forceload remove -5960 10000 -5951 10100
execute if score #rg_jn_sakura_pvpbox switch.data matches 391.. in switch:game run forceload remove -5960 10000 -5951 10100
execute if score #rg_jn_sakura_pvpbox switch.data matches 391.. in minecraft:overworld run forceload remove -5950 10000 -5941 10100
execute if score #rg_jn_sakura_pvpbox switch.data matches 391.. in switch:game run forceload remove -5950 10000 -5941 10100
execute if score #rg_jn_sakura_pvpbox switch.data matches 391.. in minecraft:overworld run forceload remove -5940 10000 -5931 10100
execute if score #rg_jn_sakura_pvpbox switch.data matches 391.. in switch:game run forceload remove -5940 10000 -5931 10100
execute if score #rg_jn_sakura_pvpbox switch.data matches 391.. in minecraft:overworld run forceload remove -5930 10000 -5921 10100
execute if score #rg_jn_sakura_pvpbox switch.data matches 391.. in switch:game run forceload remove -5930 10000 -5921 10100
execute if score #rg_jn_sakura_pvpbox switch.data matches 391.. in minecraft:overworld run forceload remove -5920 10000 -5911 10100
execute if score #rg_jn_sakura_pvpbox switch.data matches 391.. in switch:game run forceload remove -5920 10000 -5911 10100
execute if score #rg_jn_sakura_pvpbox switch.data matches 391.. in minecraft:overworld run forceload remove -5910 10000 -5900 10100
execute if score #rg_jn_sakura_pvpbox switch.data matches 391.. in switch:game run forceload remove -5910 10000 -5900 10100

execute if score #rg_jn_sakura_pvpbox switch.data matches 391.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Sakura PVP Box","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"19","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_jn_sakura_pvpbox switch.data matches 391.. run function switch:engine/log_message/apply {message:"Map `Sakura PVP Box` just regenerated!"}

execute if score #rg_jn_sakura_pvpbox switch.data matches 391.. run scoreboard players reset #rg_jn_sakura_pvpbox switch.data
execute if score #rg_jn_sakura_pvpbox switch.data matches 1.. run schedule function switch:maps/survival/jn_sakura_pvpbox/regenerate 1t

