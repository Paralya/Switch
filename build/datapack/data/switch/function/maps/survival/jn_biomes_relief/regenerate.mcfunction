
#> switch:maps/survival/jn_biomes_relief/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/jn_biomes_relief/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_jn_biomes_relief switch.data 1
execute if score #rg_jn_biomes_relief switch.data matches 1 run data modify storage switch:maps to_regenerate.jn_biomes_relief set value 2b
execute if score #rg_jn_biomes_relief switch.data matches 1 in minecraft:overworld run forceload add -10000 6000 -9992 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in switch:game run forceload add -10000 6000 -9992 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in minecraft:overworld run forceload add -9991 6000 -9982 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in switch:game run forceload add -9991 6000 -9982 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in minecraft:overworld run forceload add -9981 6000 -9973 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in switch:game run forceload add -9981 6000 -9973 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in minecraft:overworld run forceload add -9972 6000 -9963 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in switch:game run forceload add -9972 6000 -9963 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in minecraft:overworld run forceload add -9962 6000 -9954 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in switch:game run forceload add -9962 6000 -9954 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in minecraft:overworld run forceload add -9953 6000 -9944 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in switch:game run forceload add -9953 6000 -9944 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in minecraft:overworld run forceload add -9943 6000 -9935 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in switch:game run forceload add -9943 6000 -9935 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in minecraft:overworld run forceload add -9934 6000 -9926 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in switch:game run forceload add -9934 6000 -9926 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in minecraft:overworld run forceload add -9925 6000 -9916 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in switch:game run forceload add -9925 6000 -9916 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in minecraft:overworld run forceload add -9915 6000 -9907 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in switch:game run forceload add -9915 6000 -9907 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in minecraft:overworld run forceload add -9906 6000 -9897 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in switch:game run forceload add -9906 6000 -9897 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in minecraft:overworld run forceload add -9896 6000 -9888 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in switch:game run forceload add -9896 6000 -9888 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in minecraft:overworld run forceload add -9887 6000 -9878 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in switch:game run forceload add -9887 6000 -9878 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in minecraft:overworld run forceload add -9877 6000 -9869 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in switch:game run forceload add -9877 6000 -9869 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in minecraft:overworld run forceload add -9868 6000 -9860 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in switch:game run forceload add -9868 6000 -9860 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in minecraft:overworld run forceload add -9859 6000 -9850 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in switch:game run forceload add -9859 6000 -9850 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in minecraft:overworld run forceload add -9849 6000 -9841 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in switch:game run forceload add -9849 6000 -9841 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in minecraft:overworld run forceload add -9840 6000 -9831 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in switch:game run forceload add -9840 6000 -9831 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in minecraft:overworld run forceload add -9830 6000 -9822 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in switch:game run forceload add -9830 6000 -9822 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in minecraft:overworld run forceload add -9821 6000 -9812 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in switch:game run forceload add -9821 6000 -9812 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in minecraft:overworld run forceload add -9811 6000 -9802 6139
execute if score #rg_jn_biomes_relief switch.data matches 1 in switch:game run forceload add -9811 6000 -9802 6139

execute if score #rg_jn_biomes_relief switch.data matches 1 run scoreboard players set #rg_jn_biomes_relief_y switch.data 100
execute if score #rg_jn_biomes_relief switch.data matches 1 run scoreboard players set #rg_jn_biomes_relief_mod switch.data 0
execute if score #rg_jn_biomes_relief switch.data matches ..1890 summon marker run function switch:maps/survival/jn_biomes_relief/regeneration_on_marker

execute if score #rg_jn_biomes_relief switch.data matches 1891.. in switch:game run kill @e[type=item,x=-9901,y=100,z=6069,distance=..1000]
execute if score #rg_jn_biomes_relief switch.data matches 1891.. run data remove storage switch:maps to_regenerate.jn_biomes_relief

execute if score #rg_jn_biomes_relief switch.data matches 1891.. in minecraft:overworld run forceload remove -10000 6000 -9992 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in switch:game run forceload remove -10000 6000 -9992 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in minecraft:overworld run forceload remove -9991 6000 -9982 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in switch:game run forceload remove -9991 6000 -9982 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in minecraft:overworld run forceload remove -9981 6000 -9973 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in switch:game run forceload remove -9981 6000 -9973 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in minecraft:overworld run forceload remove -9972 6000 -9963 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in switch:game run forceload remove -9972 6000 -9963 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in minecraft:overworld run forceload remove -9962 6000 -9954 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in switch:game run forceload remove -9962 6000 -9954 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in minecraft:overworld run forceload remove -9953 6000 -9944 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in switch:game run forceload remove -9953 6000 -9944 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in minecraft:overworld run forceload remove -9943 6000 -9935 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in switch:game run forceload remove -9943 6000 -9935 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in minecraft:overworld run forceload remove -9934 6000 -9926 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in switch:game run forceload remove -9934 6000 -9926 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in minecraft:overworld run forceload remove -9925 6000 -9916 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in switch:game run forceload remove -9925 6000 -9916 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in minecraft:overworld run forceload remove -9915 6000 -9907 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in switch:game run forceload remove -9915 6000 -9907 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in minecraft:overworld run forceload remove -9906 6000 -9897 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in switch:game run forceload remove -9906 6000 -9897 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in minecraft:overworld run forceload remove -9896 6000 -9888 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in switch:game run forceload remove -9896 6000 -9888 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in minecraft:overworld run forceload remove -9887 6000 -9878 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in switch:game run forceload remove -9887 6000 -9878 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in minecraft:overworld run forceload remove -9877 6000 -9869 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in switch:game run forceload remove -9877 6000 -9869 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in minecraft:overworld run forceload remove -9868 6000 -9860 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in switch:game run forceload remove -9868 6000 -9860 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in minecraft:overworld run forceload remove -9859 6000 -9850 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in switch:game run forceload remove -9859 6000 -9850 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in minecraft:overworld run forceload remove -9849 6000 -9841 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in switch:game run forceload remove -9849 6000 -9841 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in minecraft:overworld run forceload remove -9840 6000 -9831 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in switch:game run forceload remove -9840 6000 -9831 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in minecraft:overworld run forceload remove -9830 6000 -9822 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in switch:game run forceload remove -9830 6000 -9822 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in minecraft:overworld run forceload remove -9821 6000 -9812 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in switch:game run forceload remove -9821 6000 -9812 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in minecraft:overworld run forceload remove -9811 6000 -9802 6139
execute if score #rg_jn_biomes_relief switch.data matches 1891.. in switch:game run forceload remove -9811 6000 -9802 6139

execute if score #rg_jn_biomes_relief switch.data matches 1891.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Biomes Relief","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"1","color":"#FFA600"},{"text":"m","color":"#FFE60A"},{"text":"34","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_jn_biomes_relief switch.data matches 1891.. run function switch:engine/log_message/apply {message:"Map `Biomes Relief` just regenerated!"}

execute if score #rg_jn_biomes_relief switch.data matches 1891.. run scoreboard players reset #rg_jn_biomes_relief switch.data
execute if score #rg_jn_biomes_relief switch.data matches 1.. run schedule function switch:maps/survival/jn_biomes_relief/regenerate 1t

