
#> switch:maps/survival/fireblast_pork/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/fireblast_pork/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_fireblast_pork switch.data 1
execute if score #rg_fireblast_pork switch.data matches 1 run data modify storage switch:maps to_regenerate.fireblast_pork set value 2b
execute if score #rg_fireblast_pork switch.data matches 1 in minecraft:overworld run forceload add 12000 -6000 12010 -5925
execute if score #rg_fireblast_pork switch.data matches 1 in switch:game run forceload add 12000 -6000 12010 -5925
execute if score #rg_fireblast_pork switch.data matches 1 in minecraft:overworld run forceload add 12011 -6000 12020 -5925
execute if score #rg_fireblast_pork switch.data matches 1 in switch:game run forceload add 12011 -6000 12020 -5925
execute if score #rg_fireblast_pork switch.data matches 1 in minecraft:overworld run forceload add 12021 -6000 12031 -5925
execute if score #rg_fireblast_pork switch.data matches 1 in switch:game run forceload add 12021 -6000 12031 -5925
execute if score #rg_fireblast_pork switch.data matches 1 in minecraft:overworld run forceload add 12032 -6000 12042 -5925
execute if score #rg_fireblast_pork switch.data matches 1 in switch:game run forceload add 12032 -6000 12042 -5925
execute if score #rg_fireblast_pork switch.data matches 1 in minecraft:overworld run forceload add 12043 -6000 12053 -5925
execute if score #rg_fireblast_pork switch.data matches 1 in switch:game run forceload add 12043 -6000 12053 -5925
execute if score #rg_fireblast_pork switch.data matches 1 in minecraft:overworld run forceload add 12054 -6000 12063 -5925
execute if score #rg_fireblast_pork switch.data matches 1 in switch:game run forceload add 12054 -6000 12063 -5925
execute if score #rg_fireblast_pork switch.data matches 1 in minecraft:overworld run forceload add 12064 -6000 12075 -5925
execute if score #rg_fireblast_pork switch.data matches 1 in switch:game run forceload add 12064 -6000 12075 -5925

execute if score #rg_fireblast_pork switch.data matches 1 run scoreboard players set #rg_fireblast_pork_y switch.data 100
execute if score #rg_fireblast_pork switch.data matches 1 run scoreboard players set #rg_fireblast_pork_mod switch.data 0
execute if score #rg_fireblast_pork switch.data matches ..399 summon marker run function switch:maps/survival/fireblast_pork/regeneration_on_marker

execute if score #rg_fireblast_pork switch.data matches 400.. in switch:game run kill @e[type=item,x=12037,y=100,z=-5962,distance=..1000]
execute if score #rg_fireblast_pork switch.data matches 400.. run data remove storage switch:maps to_regenerate.fireblast_pork

execute if score #rg_fireblast_pork switch.data matches 400.. in minecraft:overworld run forceload remove 12000 -6000 12010 -5925
execute if score #rg_fireblast_pork switch.data matches 400.. in switch:game run forceload remove 12000 -6000 12010 -5925
execute if score #rg_fireblast_pork switch.data matches 400.. in minecraft:overworld run forceload remove 12011 -6000 12020 -5925
execute if score #rg_fireblast_pork switch.data matches 400.. in switch:game run forceload remove 12011 -6000 12020 -5925
execute if score #rg_fireblast_pork switch.data matches 400.. in minecraft:overworld run forceload remove 12021 -6000 12031 -5925
execute if score #rg_fireblast_pork switch.data matches 400.. in switch:game run forceload remove 12021 -6000 12031 -5925
execute if score #rg_fireblast_pork switch.data matches 400.. in minecraft:overworld run forceload remove 12032 -6000 12042 -5925
execute if score #rg_fireblast_pork switch.data matches 400.. in switch:game run forceload remove 12032 -6000 12042 -5925
execute if score #rg_fireblast_pork switch.data matches 400.. in minecraft:overworld run forceload remove 12043 -6000 12053 -5925
execute if score #rg_fireblast_pork switch.data matches 400.. in switch:game run forceload remove 12043 -6000 12053 -5925
execute if score #rg_fireblast_pork switch.data matches 400.. in minecraft:overworld run forceload remove 12054 -6000 12063 -5925
execute if score #rg_fireblast_pork switch.data matches 400.. in switch:game run forceload remove 12054 -6000 12063 -5925
execute if score #rg_fireblast_pork switch.data matches 400.. in minecraft:overworld run forceload remove 12064 -6000 12075 -5925
execute if score #rg_fireblast_pork switch.data matches 400.. in switch:game run forceload remove 12064 -6000 12075 -5925

execute if score #rg_fireblast_pork switch.data matches 400.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Vegan Pork","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"19","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_fireblast_pork switch.data matches 400.. run function switch:engine/log_message/apply {message:"Map `Vegan Pork` just regenerated!"}

execute if score #rg_fireblast_pork switch.data matches 400.. run scoreboard players reset #rg_fireblast_pork switch.data
execute if score #rg_fireblast_pork switch.data matches 1.. run schedule function switch:maps/survival/fireblast_pork/regenerate 1t

