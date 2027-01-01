
#> switch:maps/survival/jn_one_in_the_chamber_2/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/jn_one_in_the_chamber_2/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_jn_one_in_the_chamber_2 switch.data 1
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 1 run data modify storage switch:maps to_regenerate.jn_one_in_the_chamber_2 set value 2b
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 1 in minecraft:overworld run forceload add -10000 8000 -9989 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 1 in switch:game run forceload add -10000 8000 -9989 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 1 in minecraft:overworld run forceload add -9988 8000 -9978 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 1 in switch:game run forceload add -9988 8000 -9978 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 1 in minecraft:overworld run forceload add -9977 8000 -9966 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 1 in switch:game run forceload add -9977 8000 -9966 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 1 in minecraft:overworld run forceload add -9965 8000 -9954 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 1 in switch:game run forceload add -9965 8000 -9954 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 1 in minecraft:overworld run forceload add -9953 8000 -9943 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 1 in switch:game run forceload add -9953 8000 -9943 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 1 in minecraft:overworld run forceload add -9942 8000 -9931 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 1 in switch:game run forceload add -9942 8000 -9931 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 1 in minecraft:overworld run forceload add -9930 8000 -9919 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 1 in switch:game run forceload add -9930 8000 -9919 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 1 in minecraft:overworld run forceload add -9918 8000 -9908 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 1 in switch:game run forceload add -9918 8000 -9908 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 1 in minecraft:overworld run forceload add -9907 8000 -9896 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 1 in switch:game run forceload add -9907 8000 -9896 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 1 in minecraft:overworld run forceload add -9895 8000 -9884 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 1 in switch:game run forceload add -9895 8000 -9884 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 1 in minecraft:overworld run forceload add -9883 8000 -9873 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 1 in switch:game run forceload add -9883 8000 -9873 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 1 in minecraft:overworld run forceload add -9872 8000 -9860 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 1 in switch:game run forceload add -9872 8000 -9860 8100

execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 1 run scoreboard players set #rg_jn_one_in_the_chamber_2_y switch.data 100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 1 run scoreboard players set #rg_jn_one_in_the_chamber_2_mod switch.data 0
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches ..696 summon marker run function switch:maps/survival/jn_one_in_the_chamber_2/regeneration_on_marker

execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 697.. in switch:game run kill @e[type=item,x=-9930,y=100,z=8050,distance=..1000]
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 697.. run data remove storage switch:maps to_regenerate.jn_one_in_the_chamber_2

execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 697.. in minecraft:overworld run forceload remove -10000 8000 -9989 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 697.. in switch:game run forceload remove -10000 8000 -9989 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 697.. in minecraft:overworld run forceload remove -9988 8000 -9978 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 697.. in switch:game run forceload remove -9988 8000 -9978 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 697.. in minecraft:overworld run forceload remove -9977 8000 -9966 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 697.. in switch:game run forceload remove -9977 8000 -9966 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 697.. in minecraft:overworld run forceload remove -9965 8000 -9954 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 697.. in switch:game run forceload remove -9965 8000 -9954 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 697.. in minecraft:overworld run forceload remove -9953 8000 -9943 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 697.. in switch:game run forceload remove -9953 8000 -9943 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 697.. in minecraft:overworld run forceload remove -9942 8000 -9931 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 697.. in switch:game run forceload remove -9942 8000 -9931 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 697.. in minecraft:overworld run forceload remove -9930 8000 -9919 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 697.. in switch:game run forceload remove -9930 8000 -9919 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 697.. in minecraft:overworld run forceload remove -9918 8000 -9908 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 697.. in switch:game run forceload remove -9918 8000 -9908 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 697.. in minecraft:overworld run forceload remove -9907 8000 -9896 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 697.. in switch:game run forceload remove -9907 8000 -9896 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 697.. in minecraft:overworld run forceload remove -9895 8000 -9884 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 697.. in switch:game run forceload remove -9895 8000 -9884 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 697.. in minecraft:overworld run forceload remove -9883 8000 -9873 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 697.. in switch:game run forceload remove -9883 8000 -9873 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 697.. in minecraft:overworld run forceload remove -9872 8000 -9860 8100
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 697.. in switch:game run forceload remove -9872 8000 -9860 8100

execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 697.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Multi-biomes Boxes 2","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"34","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 697.. run function switch:engine/log_message/apply {message:"Map `Multi-biomes Boxes 2` just regenerated!"}

execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 697.. run scoreboard players reset #rg_jn_one_in_the_chamber_2 switch.data
execute if score #rg_jn_one_in_the_chamber_2 switch.data matches 1.. run schedule function switch:maps/survival/jn_one_in_the_chamber_2/regenerate 1t

