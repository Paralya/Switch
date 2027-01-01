
#> switch:maps/survival/jn_one_in_the_chamber_1/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/jn_one_in_the_chamber_1/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_jn_one_in_the_chamber_1 switch.data 1
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 1 run data modify storage switch:maps to_regenerate.jn_one_in_the_chamber_1 set value 2b
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 1 in minecraft:overworld run forceload add -10000 10000 -9992 10120
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 1 in switch:game run forceload add -10000 10000 -9992 10120
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 1 in minecraft:overworld run forceload add -9991 10000 -9984 10120
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 1 in switch:game run forceload add -9991 10000 -9984 10120
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 1 in minecraft:overworld run forceload add -9983 10000 -9975 10120
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 1 in switch:game run forceload add -9983 10000 -9975 10120
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 1 in minecraft:overworld run forceload add -9974 10000 -9966 10120
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 1 in switch:game run forceload add -9974 10000 -9966 10120
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 1 in minecraft:overworld run forceload add -9965 10000 -9958 10120
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 1 in switch:game run forceload add -9965 10000 -9958 10120
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 1 in minecraft:overworld run forceload add -9957 10000 -9949 10120
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 1 in switch:game run forceload add -9957 10000 -9949 10120
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 1 in minecraft:overworld run forceload add -9948 10000 -9940 10120
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 1 in switch:game run forceload add -9948 10000 -9940 10120
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 1 in minecraft:overworld run forceload add -9939 10000 -9932 10120
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 1 in switch:game run forceload add -9939 10000 -9932 10120
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 1 in minecraft:overworld run forceload add -9931 10000 -9922 10120
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 1 in switch:game run forceload add -9931 10000 -9922 10120

execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 1 run scoreboard players set #rg_jn_one_in_the_chamber_1_y switch.data 100
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 1 run scoreboard players set #rg_jn_one_in_the_chamber_1_mod switch.data 0
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches ..207 summon marker run function switch:maps/survival/jn_one_in_the_chamber_1/regeneration_on_marker

execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 208.. in switch:game run kill @e[type=item,x=-9961,y=100,z=10060,distance=..1000]
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 208.. run data remove storage switch:maps to_regenerate.jn_one_in_the_chamber_1

execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 208.. in minecraft:overworld run forceload remove -10000 10000 -9992 10120
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 208.. in switch:game run forceload remove -10000 10000 -9992 10120
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 208.. in minecraft:overworld run forceload remove -9991 10000 -9984 10120
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 208.. in switch:game run forceload remove -9991 10000 -9984 10120
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 208.. in minecraft:overworld run forceload remove -9983 10000 -9975 10120
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 208.. in switch:game run forceload remove -9983 10000 -9975 10120
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 208.. in minecraft:overworld run forceload remove -9974 10000 -9966 10120
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 208.. in switch:game run forceload remove -9974 10000 -9966 10120
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 208.. in minecraft:overworld run forceload remove -9965 10000 -9958 10120
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 208.. in switch:game run forceload remove -9965 10000 -9958 10120
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 208.. in minecraft:overworld run forceload remove -9957 10000 -9949 10120
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 208.. in switch:game run forceload remove -9957 10000 -9949 10120
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 208.. in minecraft:overworld run forceload remove -9948 10000 -9940 10120
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 208.. in switch:game run forceload remove -9948 10000 -9940 10120
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 208.. in minecraft:overworld run forceload remove -9939 10000 -9932 10120
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 208.. in switch:game run forceload remove -9939 10000 -9932 10120
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 208.. in minecraft:overworld run forceload remove -9931 10000 -9922 10120
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 208.. in switch:game run forceload remove -9931 10000 -9922 10120

execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 208.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Multi-biomes Boxes 1","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"10","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 208.. run function switch:engine/log_message/apply {message:"Map `Multi-biomes Boxes 1` just regenerated!"}

execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 208.. run scoreboard players reset #rg_jn_one_in_the_chamber_1 switch.data
execute if score #rg_jn_one_in_the_chamber_1 switch.data matches 1.. run schedule function switch:maps/survival/jn_one_in_the_chamber_1/regenerate 1t

