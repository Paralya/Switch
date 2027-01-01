
#> switch:maps/survival/fireblast_bubulle/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/fireblast_bubulle/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_fireblast_bubulle switch.data 1
execute if score #rg_fireblast_bubulle switch.data matches 1 run data modify storage switch:maps to_regenerate.fireblast_bubulle set value 2b
execute if score #rg_fireblast_bubulle switch.data matches 1 in minecraft:overworld run forceload add 12000 -10000 12010 -9925
execute if score #rg_fireblast_bubulle switch.data matches 1 in switch:game run forceload add 12000 -10000 12010 -9925
execute if score #rg_fireblast_bubulle switch.data matches 1 in minecraft:overworld run forceload add 12011 -10000 12020 -9925
execute if score #rg_fireblast_bubulle switch.data matches 1 in switch:game run forceload add 12011 -10000 12020 -9925
execute if score #rg_fireblast_bubulle switch.data matches 1 in minecraft:overworld run forceload add 12021 -10000 12031 -9925
execute if score #rg_fireblast_bubulle switch.data matches 1 in switch:game run forceload add 12021 -10000 12031 -9925
execute if score #rg_fireblast_bubulle switch.data matches 1 in minecraft:overworld run forceload add 12032 -10000 12042 -9925
execute if score #rg_fireblast_bubulle switch.data matches 1 in switch:game run forceload add 12032 -10000 12042 -9925
execute if score #rg_fireblast_bubulle switch.data matches 1 in minecraft:overworld run forceload add 12043 -10000 12053 -9925
execute if score #rg_fireblast_bubulle switch.data matches 1 in switch:game run forceload add 12043 -10000 12053 -9925
execute if score #rg_fireblast_bubulle switch.data matches 1 in minecraft:overworld run forceload add 12054 -10000 12063 -9925
execute if score #rg_fireblast_bubulle switch.data matches 1 in switch:game run forceload add 12054 -10000 12063 -9925
execute if score #rg_fireblast_bubulle switch.data matches 1 in minecraft:overworld run forceload add 12064 -10000 12075 -9925
execute if score #rg_fireblast_bubulle switch.data matches 1 in switch:game run forceload add 12064 -10000 12075 -9925

execute if score #rg_fireblast_bubulle switch.data matches 1 run scoreboard players set #rg_fireblast_bubulle_y switch.data 100
execute if score #rg_fireblast_bubulle switch.data matches 1 run scoreboard players set #rg_fireblast_bubulle_mod switch.data 0
execute if score #rg_fireblast_bubulle switch.data matches ..399 summon marker run function switch:maps/survival/fireblast_bubulle/regeneration_on_marker

execute if score #rg_fireblast_bubulle switch.data matches 400.. in switch:game run kill @e[type=item,x=12037,y=100,z=-9962,distance=..1000]
execute if score #rg_fireblast_bubulle switch.data matches 400.. run data remove storage switch:maps to_regenerate.fireblast_bubulle

execute if score #rg_fireblast_bubulle switch.data matches 400.. in minecraft:overworld run forceload remove 12000 -10000 12010 -9925
execute if score #rg_fireblast_bubulle switch.data matches 400.. in switch:game run forceload remove 12000 -10000 12010 -9925
execute if score #rg_fireblast_bubulle switch.data matches 400.. in minecraft:overworld run forceload remove 12011 -10000 12020 -9925
execute if score #rg_fireblast_bubulle switch.data matches 400.. in switch:game run forceload remove 12011 -10000 12020 -9925
execute if score #rg_fireblast_bubulle switch.data matches 400.. in minecraft:overworld run forceload remove 12021 -10000 12031 -9925
execute if score #rg_fireblast_bubulle switch.data matches 400.. in switch:game run forceload remove 12021 -10000 12031 -9925
execute if score #rg_fireblast_bubulle switch.data matches 400.. in minecraft:overworld run forceload remove 12032 -10000 12042 -9925
execute if score #rg_fireblast_bubulle switch.data matches 400.. in switch:game run forceload remove 12032 -10000 12042 -9925
execute if score #rg_fireblast_bubulle switch.data matches 400.. in minecraft:overworld run forceload remove 12043 -10000 12053 -9925
execute if score #rg_fireblast_bubulle switch.data matches 400.. in switch:game run forceload remove 12043 -10000 12053 -9925
execute if score #rg_fireblast_bubulle switch.data matches 400.. in minecraft:overworld run forceload remove 12054 -10000 12063 -9925
execute if score #rg_fireblast_bubulle switch.data matches 400.. in switch:game run forceload remove 12054 -10000 12063 -9925
execute if score #rg_fireblast_bubulle switch.data matches 400.. in minecraft:overworld run forceload remove 12064 -10000 12075 -9925
execute if score #rg_fireblast_bubulle switch.data matches 400.. in switch:game run forceload remove 12064 -10000 12075 -9925

execute if score #rg_fireblast_bubulle switch.data matches 400.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Bubulle","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"19","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_fireblast_bubulle switch.data matches 400.. run function switch:engine/log_message/apply {message:"Map `Bubulle` just regenerated!"}

execute if score #rg_fireblast_bubulle switch.data matches 400.. run scoreboard players reset #rg_fireblast_bubulle switch.data
execute if score #rg_fireblast_bubulle switch.data matches 1.. run schedule function switch:maps/survival/fireblast_bubulle/regenerate 1t

