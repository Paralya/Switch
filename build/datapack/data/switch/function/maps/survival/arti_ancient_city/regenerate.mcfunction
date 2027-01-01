
#> switch:maps/survival/arti_ancient_city/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/arti_ancient_city/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_arti_ancient_city switch.data 1
execute if score #rg_arti_ancient_city switch.data matches 1 run data modify storage switch:maps to_regenerate.arti_ancient_city set value 2b
execute if score #rg_arti_ancient_city switch.data matches 1 in minecraft:overworld run forceload add 2000 -12000 2008 -11883
execute if score #rg_arti_ancient_city switch.data matches 1 in switch:game run forceload add 2000 -12000 2008 -11883
execute if score #rg_arti_ancient_city switch.data matches 1 in minecraft:overworld run forceload add 2009 -12000 2017 -11883
execute if score #rg_arti_ancient_city switch.data matches 1 in switch:game run forceload add 2009 -12000 2017 -11883
execute if score #rg_arti_ancient_city switch.data matches 1 in minecraft:overworld run forceload add 2018 -12000 2027 -11883
execute if score #rg_arti_ancient_city switch.data matches 1 in switch:game run forceload add 2018 -12000 2027 -11883
execute if score #rg_arti_ancient_city switch.data matches 1 in minecraft:overworld run forceload add 2028 -12000 2036 -11883
execute if score #rg_arti_ancient_city switch.data matches 1 in switch:game run forceload add 2028 -12000 2036 -11883
execute if score #rg_arti_ancient_city switch.data matches 1 in minecraft:overworld run forceload add 2037 -12000 2045 -11883
execute if score #rg_arti_ancient_city switch.data matches 1 in switch:game run forceload add 2037 -12000 2045 -11883
execute if score #rg_arti_ancient_city switch.data matches 1 in minecraft:overworld run forceload add 2046 -12000 2055 -11883
execute if score #rg_arti_ancient_city switch.data matches 1 in switch:game run forceload add 2046 -12000 2055 -11883
execute if score #rg_arti_ancient_city switch.data matches 1 in minecraft:overworld run forceload add 2056 -12000 2064 -11883
execute if score #rg_arti_ancient_city switch.data matches 1 in switch:game run forceload add 2056 -12000 2064 -11883
execute if score #rg_arti_ancient_city switch.data matches 1 in minecraft:overworld run forceload add 2065 -12000 2073 -11883
execute if score #rg_arti_ancient_city switch.data matches 1 in switch:game run forceload add 2065 -12000 2073 -11883
execute if score #rg_arti_ancient_city switch.data matches 1 in minecraft:overworld run forceload add 2074 -12000 2082 -11883
execute if score #rg_arti_ancient_city switch.data matches 1 in switch:game run forceload add 2074 -12000 2082 -11883
execute if score #rg_arti_ancient_city switch.data matches 1 in minecraft:overworld run forceload add 2083 -12000 2091 -11883
execute if score #rg_arti_ancient_city switch.data matches 1 in switch:game run forceload add 2083 -12000 2091 -11883
execute if score #rg_arti_ancient_city switch.data matches 1 in minecraft:overworld run forceload add 2092 -12000 2101 -11883
execute if score #rg_arti_ancient_city switch.data matches 1 in switch:game run forceload add 2092 -12000 2101 -11883
execute if score #rg_arti_ancient_city switch.data matches 1 in minecraft:overworld run forceload add 2102 -12000 2111 -11883
execute if score #rg_arti_ancient_city switch.data matches 1 in switch:game run forceload add 2102 -12000 2111 -11883

execute if score #rg_arti_ancient_city switch.data matches 1 run scoreboard players set #rg_arti_ancient_city_y switch.data 100
execute if score #rg_arti_ancient_city switch.data matches 1 run scoreboard players set #rg_arti_ancient_city_mod switch.data 0
execute if score #rg_arti_ancient_city switch.data matches ..624 summon marker run function switch:maps/survival/arti_ancient_city/regeneration_on_marker

execute if score #rg_arti_ancient_city switch.data matches 625.. in switch:game run kill @e[type=item,x=2055,y=100,z=-11941,distance=..1000]
execute if score #rg_arti_ancient_city switch.data matches 625.. run data remove storage switch:maps to_regenerate.arti_ancient_city

execute if score #rg_arti_ancient_city switch.data matches 625.. in minecraft:overworld run forceload remove 2000 -12000 2008 -11883
execute if score #rg_arti_ancient_city switch.data matches 625.. in switch:game run forceload remove 2000 -12000 2008 -11883
execute if score #rg_arti_ancient_city switch.data matches 625.. in minecraft:overworld run forceload remove 2009 -12000 2017 -11883
execute if score #rg_arti_ancient_city switch.data matches 625.. in switch:game run forceload remove 2009 -12000 2017 -11883
execute if score #rg_arti_ancient_city switch.data matches 625.. in minecraft:overworld run forceload remove 2018 -12000 2027 -11883
execute if score #rg_arti_ancient_city switch.data matches 625.. in switch:game run forceload remove 2018 -12000 2027 -11883
execute if score #rg_arti_ancient_city switch.data matches 625.. in minecraft:overworld run forceload remove 2028 -12000 2036 -11883
execute if score #rg_arti_ancient_city switch.data matches 625.. in switch:game run forceload remove 2028 -12000 2036 -11883
execute if score #rg_arti_ancient_city switch.data matches 625.. in minecraft:overworld run forceload remove 2037 -12000 2045 -11883
execute if score #rg_arti_ancient_city switch.data matches 625.. in switch:game run forceload remove 2037 -12000 2045 -11883
execute if score #rg_arti_ancient_city switch.data matches 625.. in minecraft:overworld run forceload remove 2046 -12000 2055 -11883
execute if score #rg_arti_ancient_city switch.data matches 625.. in switch:game run forceload remove 2046 -12000 2055 -11883
execute if score #rg_arti_ancient_city switch.data matches 625.. in minecraft:overworld run forceload remove 2056 -12000 2064 -11883
execute if score #rg_arti_ancient_city switch.data matches 625.. in switch:game run forceload remove 2056 -12000 2064 -11883
execute if score #rg_arti_ancient_city switch.data matches 625.. in minecraft:overworld run forceload remove 2065 -12000 2073 -11883
execute if score #rg_arti_ancient_city switch.data matches 625.. in switch:game run forceload remove 2065 -12000 2073 -11883
execute if score #rg_arti_ancient_city switch.data matches 625.. in minecraft:overworld run forceload remove 2074 -12000 2082 -11883
execute if score #rg_arti_ancient_city switch.data matches 625.. in switch:game run forceload remove 2074 -12000 2082 -11883
execute if score #rg_arti_ancient_city switch.data matches 625.. in minecraft:overworld run forceload remove 2083 -12000 2091 -11883
execute if score #rg_arti_ancient_city switch.data matches 625.. in switch:game run forceload remove 2083 -12000 2091 -11883
execute if score #rg_arti_ancient_city switch.data matches 625.. in minecraft:overworld run forceload remove 2092 -12000 2101 -11883
execute if score #rg_arti_ancient_city switch.data matches 625.. in switch:game run forceload remove 2092 -12000 2101 -11883
execute if score #rg_arti_ancient_city switch.data matches 625.. in minecraft:overworld run forceload remove 2102 -12000 2111 -11883
execute if score #rg_arti_ancient_city switch.data matches 625.. in switch:game run forceload remove 2102 -12000 2111 -11883

execute if score #rg_arti_ancient_city switch.data matches 625.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Big Ancient City","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"31","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_arti_ancient_city switch.data matches 625.. run function switch:engine/log_message/apply {message:"Map `Big Ancient City` just regenerated!"}

execute if score #rg_arti_ancient_city switch.data matches 625.. run scoreboard players reset #rg_arti_ancient_city switch.data
execute if score #rg_arti_ancient_city switch.data matches 1.. run schedule function switch:maps/survival/arti_ancient_city/regenerate 1t

