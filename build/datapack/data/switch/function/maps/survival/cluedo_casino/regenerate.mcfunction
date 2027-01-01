
#> switch:maps/survival/cluedo_casino/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/cluedo_casino/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_cluedo_casino switch.data 1
execute if score #rg_cluedo_casino switch.data matches 1 run data modify storage switch:maps to_regenerate.cluedo_casino set value 2b
execute if score #rg_cluedo_casino switch.data matches 1 in minecraft:overworld run forceload add 6000 -12000 6010 -11931
execute if score #rg_cluedo_casino switch.data matches 1 in switch:game run forceload add 6000 -12000 6010 -11931
execute if score #rg_cluedo_casino switch.data matches 1 in minecraft:overworld run forceload add 6011 -12000 6020 -11931
execute if score #rg_cluedo_casino switch.data matches 1 in switch:game run forceload add 6011 -12000 6020 -11931
execute if score #rg_cluedo_casino switch.data matches 1 in minecraft:overworld run forceload add 6021 -12000 6031 -11931
execute if score #rg_cluedo_casino switch.data matches 1 in switch:game run forceload add 6021 -12000 6031 -11931
execute if score #rg_cluedo_casino switch.data matches 1 in minecraft:overworld run forceload add 6032 -12000 6042 -11931
execute if score #rg_cluedo_casino switch.data matches 1 in switch:game run forceload add 6032 -12000 6042 -11931
execute if score #rg_cluedo_casino switch.data matches 1 in minecraft:overworld run forceload add 6043 -12000 6053 -11931
execute if score #rg_cluedo_casino switch.data matches 1 in switch:game run forceload add 6043 -12000 6053 -11931
execute if score #rg_cluedo_casino switch.data matches 1 in minecraft:overworld run forceload add 6054 -12000 6063 -11931
execute if score #rg_cluedo_casino switch.data matches 1 in switch:game run forceload add 6054 -12000 6063 -11931
execute if score #rg_cluedo_casino switch.data matches 1 in minecraft:overworld run forceload add 6064 -12000 6075 -11931
execute if score #rg_cluedo_casino switch.data matches 1 in switch:game run forceload add 6064 -12000 6075 -11931

execute if score #rg_cluedo_casino switch.data matches 1 run scoreboard players set #rg_cluedo_casino_y switch.data 100
execute if score #rg_cluedo_casino switch.data matches 1 run scoreboard players set #rg_cluedo_casino_mod switch.data 0
execute if score #rg_cluedo_casino switch.data matches ..420 summon marker run function switch:maps/survival/cluedo_casino/regeneration_on_marker

execute if score #rg_cluedo_casino switch.data matches 421.. in switch:game run kill @e[type=item,x=6037,y=100,z=-11965,distance=..1000]
execute if score #rg_cluedo_casino switch.data matches 421.. run data remove storage switch:maps to_regenerate.cluedo_casino

execute if score #rg_cluedo_casino switch.data matches 421.. in minecraft:overworld run forceload remove 6000 -12000 6010 -11931
execute if score #rg_cluedo_casino switch.data matches 421.. in switch:game run forceload remove 6000 -12000 6010 -11931
execute if score #rg_cluedo_casino switch.data matches 421.. in minecraft:overworld run forceload remove 6011 -12000 6020 -11931
execute if score #rg_cluedo_casino switch.data matches 421.. in switch:game run forceload remove 6011 -12000 6020 -11931
execute if score #rg_cluedo_casino switch.data matches 421.. in minecraft:overworld run forceload remove 6021 -12000 6031 -11931
execute if score #rg_cluedo_casino switch.data matches 421.. in switch:game run forceload remove 6021 -12000 6031 -11931
execute if score #rg_cluedo_casino switch.data matches 421.. in minecraft:overworld run forceload remove 6032 -12000 6042 -11931
execute if score #rg_cluedo_casino switch.data matches 421.. in switch:game run forceload remove 6032 -12000 6042 -11931
execute if score #rg_cluedo_casino switch.data matches 421.. in minecraft:overworld run forceload remove 6043 -12000 6053 -11931
execute if score #rg_cluedo_casino switch.data matches 421.. in switch:game run forceload remove 6043 -12000 6053 -11931
execute if score #rg_cluedo_casino switch.data matches 421.. in minecraft:overworld run forceload remove 6054 -12000 6063 -11931
execute if score #rg_cluedo_casino switch.data matches 421.. in switch:game run forceload remove 6054 -12000 6063 -11931
execute if score #rg_cluedo_casino switch.data matches 421.. in minecraft:overworld run forceload remove 6064 -12000 6075 -11931
execute if score #rg_cluedo_casino switch.data matches 421.. in switch:game run forceload remove 6064 -12000 6075 -11931

execute if score #rg_cluedo_casino switch.data matches 421.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Cluedo Casino","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"21","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_cluedo_casino switch.data matches 421.. run function switch:engine/log_message/apply {message:"Map `Cluedo Casino` just regenerated!"}

execute if score #rg_cluedo_casino switch.data matches 421.. run scoreboard players reset #rg_cluedo_casino switch.data
execute if score #rg_cluedo_casino switch.data matches 1.. run schedule function switch:maps/survival/cluedo_casino/regenerate 1t

