
#> switch:maps/survival/nether_storm/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/nether_storm/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_nether_storm switch.data 1
execute if score #rg_nether_storm switch.data matches 1 run data modify storage switch:maps to_regenerate.nether_storm set value 2b
execute if score #rg_nether_storm switch.data matches 1 in minecraft:overworld run forceload add 10000 4000 10011 4074
execute if score #rg_nether_storm switch.data matches 1 in switch:game run forceload add 10000 4000 10011 4074
execute if score #rg_nether_storm switch.data matches 1 in minecraft:overworld run forceload add 10012 4000 10024 4074
execute if score #rg_nether_storm switch.data matches 1 in switch:game run forceload add 10012 4000 10024 4074
execute if score #rg_nether_storm switch.data matches 1 in minecraft:overworld run forceload add 10025 4000 10036 4074
execute if score #rg_nether_storm switch.data matches 1 in switch:game run forceload add 10025 4000 10036 4074
execute if score #rg_nether_storm switch.data matches 1 in minecraft:overworld run forceload add 10037 4000 10048 4074
execute if score #rg_nether_storm switch.data matches 1 in switch:game run forceload add 10037 4000 10048 4074
execute if score #rg_nether_storm switch.data matches 1 in minecraft:overworld run forceload add 10049 4000 10061 4074
execute if score #rg_nether_storm switch.data matches 1 in switch:game run forceload add 10049 4000 10061 4074
execute if score #rg_nether_storm switch.data matches 1 in minecraft:overworld run forceload add 10062 4000 10073 4074
execute if score #rg_nether_storm switch.data matches 1 in switch:game run forceload add 10062 4000 10073 4074
execute if score #rg_nether_storm switch.data matches 1 in minecraft:overworld run forceload add 10074 4000 10085 4074
execute if score #rg_nether_storm switch.data matches 1 in switch:game run forceload add 10074 4000 10085 4074
execute if score #rg_nether_storm switch.data matches 1 in minecraft:overworld run forceload add 10086 4000 10098 4074
execute if score #rg_nether_storm switch.data matches 1 in switch:game run forceload add 10086 4000 10098 4074
execute if score #rg_nether_storm switch.data matches 1 in minecraft:overworld run forceload add 10099 4000 10111 4074
execute if score #rg_nether_storm switch.data matches 1 in switch:game run forceload add 10099 4000 10111 4074

execute if score #rg_nether_storm switch.data matches 1 run scoreboard players set #rg_nether_storm_y switch.data 100
execute if score #rg_nether_storm switch.data matches 1 run scoreboard players set #rg_nether_storm_mod switch.data 0
execute if score #rg_nether_storm switch.data matches ..450 summon marker run function switch:maps/survival/nether_storm/regeneration_on_marker

execute if score #rg_nether_storm switch.data matches 451.. in switch:game run kill @e[type=item,x=10055,y=100,z=4037,distance=..1000]
execute if score #rg_nether_storm switch.data matches 451.. run data remove storage switch:maps to_regenerate.nether_storm

execute if score #rg_nether_storm switch.data matches 451.. in minecraft:overworld run forceload remove 10000 4000 10011 4074
execute if score #rg_nether_storm switch.data matches 451.. in switch:game run forceload remove 10000 4000 10011 4074
execute if score #rg_nether_storm switch.data matches 451.. in minecraft:overworld run forceload remove 10012 4000 10024 4074
execute if score #rg_nether_storm switch.data matches 451.. in switch:game run forceload remove 10012 4000 10024 4074
execute if score #rg_nether_storm switch.data matches 451.. in minecraft:overworld run forceload remove 10025 4000 10036 4074
execute if score #rg_nether_storm switch.data matches 451.. in switch:game run forceload remove 10025 4000 10036 4074
execute if score #rg_nether_storm switch.data matches 451.. in minecraft:overworld run forceload remove 10037 4000 10048 4074
execute if score #rg_nether_storm switch.data matches 451.. in switch:game run forceload remove 10037 4000 10048 4074
execute if score #rg_nether_storm switch.data matches 451.. in minecraft:overworld run forceload remove 10049 4000 10061 4074
execute if score #rg_nether_storm switch.data matches 451.. in switch:game run forceload remove 10049 4000 10061 4074
execute if score #rg_nether_storm switch.data matches 451.. in minecraft:overworld run forceload remove 10062 4000 10073 4074
execute if score #rg_nether_storm switch.data matches 451.. in switch:game run forceload remove 10062 4000 10073 4074
execute if score #rg_nether_storm switch.data matches 451.. in minecraft:overworld run forceload remove 10074 4000 10085 4074
execute if score #rg_nether_storm switch.data matches 451.. in switch:game run forceload remove 10074 4000 10085 4074
execute if score #rg_nether_storm switch.data matches 451.. in minecraft:overworld run forceload remove 10086 4000 10098 4074
execute if score #rg_nether_storm switch.data matches 451.. in switch:game run forceload remove 10086 4000 10098 4074
execute if score #rg_nether_storm switch.data matches 451.. in minecraft:overworld run forceload remove 10099 4000 10111 4074
execute if score #rg_nether_storm switch.data matches 451.. in switch:game run forceload remove 10099 4000 10111 4074

execute if score #rg_nether_storm switch.data matches 451.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Nether Storm","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"22","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_nether_storm switch.data matches 451.. run function switch:engine/log_message/apply {message:"Map `Nether Storm` just regenerated!"}

execute if score #rg_nether_storm switch.data matches 451.. run scoreboard players reset #rg_nether_storm switch.data
execute if score #rg_nether_storm switch.data matches 1.. run schedule function switch:maps/survival/nether_storm/regenerate 1t

