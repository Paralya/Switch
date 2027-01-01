
#> switch:maps/survival/elza_dual_biomes/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/elza_dual_biomes/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_elza_dual_biomes switch.data 1
execute if score #rg_elza_dual_biomes switch.data matches 1 run data modify storage switch:maps to_regenerate.elza_dual_biomes set value 2b
execute if score #rg_elza_dual_biomes switch.data matches 1 in minecraft:overworld run forceload add -2000 -12000 -1993 -11958
execute if score #rg_elza_dual_biomes switch.data matches 1 in switch:game run forceload add -2000 -12000 -1993 -11958
execute if score #rg_elza_dual_biomes switch.data matches 1 in minecraft:overworld run forceload add -1992 -12000 -1984 -11958
execute if score #rg_elza_dual_biomes switch.data matches 1 in switch:game run forceload add -1992 -12000 -1984 -11958
execute if score #rg_elza_dual_biomes switch.data matches 1 in minecraft:overworld run forceload add -1983 -12000 -1976 -11958
execute if score #rg_elza_dual_biomes switch.data matches 1 in switch:game run forceload add -1983 -12000 -1976 -11958
execute if score #rg_elza_dual_biomes switch.data matches 1 in minecraft:overworld run forceload add -1975 -12000 -1967 -11958
execute if score #rg_elza_dual_biomes switch.data matches 1 in switch:game run forceload add -1975 -12000 -1967 -11958
execute if score #rg_elza_dual_biomes switch.data matches 1 in minecraft:overworld run forceload add -1966 -12000 -1958 -11958
execute if score #rg_elza_dual_biomes switch.data matches 1 in switch:game run forceload add -1966 -12000 -1958 -11958

execute if score #rg_elza_dual_biomes switch.data matches 1 run scoreboard players set #rg_elza_dual_biomes_y switch.data 100
execute if score #rg_elza_dual_biomes switch.data matches 1 run scoreboard players set #rg_elza_dual_biomes_mod switch.data 0
execute if score #rg_elza_dual_biomes switch.data matches ..380 summon marker run function switch:maps/survival/elza_dual_biomes/regeneration_on_marker

execute if score #rg_elza_dual_biomes switch.data matches 381.. in switch:game run kill @e[type=item,x=-1979,y=100,z=-11979,distance=..1000]
execute if score #rg_elza_dual_biomes switch.data matches 381.. run data remove storage switch:maps to_regenerate.elza_dual_biomes

execute if score #rg_elza_dual_biomes switch.data matches 381.. in minecraft:overworld run forceload remove -2000 -12000 -1993 -11958
execute if score #rg_elza_dual_biomes switch.data matches 381.. in switch:game run forceload remove -2000 -12000 -1993 -11958
execute if score #rg_elza_dual_biomes switch.data matches 381.. in minecraft:overworld run forceload remove -1992 -12000 -1984 -11958
execute if score #rg_elza_dual_biomes switch.data matches 381.. in switch:game run forceload remove -1992 -12000 -1984 -11958
execute if score #rg_elza_dual_biomes switch.data matches 381.. in minecraft:overworld run forceload remove -1983 -12000 -1976 -11958
execute if score #rg_elza_dual_biomes switch.data matches 381.. in switch:game run forceload remove -1983 -12000 -1976 -11958
execute if score #rg_elza_dual_biomes switch.data matches 381.. in minecraft:overworld run forceload remove -1975 -12000 -1967 -11958
execute if score #rg_elza_dual_biomes switch.data matches 381.. in switch:game run forceload remove -1975 -12000 -1967 -11958
execute if score #rg_elza_dual_biomes switch.data matches 381.. in minecraft:overworld run forceload remove -1966 -12000 -1958 -11958
execute if score #rg_elza_dual_biomes switch.data matches 381.. in switch:game run forceload remove -1966 -12000 -1958 -11958

execute if score #rg_elza_dual_biomes switch.data matches 381.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Dual Biomes","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"19","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_elza_dual_biomes switch.data matches 381.. run function switch:engine/log_message/apply {message:"Map `Dual Biomes` just regenerated!"}

execute if score #rg_elza_dual_biomes switch.data matches 381.. run scoreboard players reset #rg_elza_dual_biomes switch.data
execute if score #rg_elza_dual_biomes switch.data matches 1.. run schedule function switch:maps/survival/elza_dual_biomes/regenerate 1t

