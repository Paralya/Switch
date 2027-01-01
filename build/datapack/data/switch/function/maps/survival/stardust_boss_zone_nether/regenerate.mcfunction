
#> switch:maps/survival/stardust_boss_zone_nether/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/stardust_boss_zone_nether/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_stardust_boss_zone_nether switch.data 1
execute if score #rg_stardust_boss_zone_nether switch.data matches 1 run data modify storage switch:maps to_regenerate.stardust_boss_zone_nether set value 2b
execute if score #rg_stardust_boss_zone_nether switch.data matches 1 in minecraft:overworld run forceload add -6000 -10000 -5993 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 1 in switch:game run forceload add -6000 -10000 -5993 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 1 in minecraft:overworld run forceload add -5992 -10000 -5985 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 1 in switch:game run forceload add -5992 -10000 -5985 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 1 in minecraft:overworld run forceload add -5984 -10000 -5978 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 1 in switch:game run forceload add -5984 -10000 -5978 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 1 in minecraft:overworld run forceload add -5977 -10000 -5970 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 1 in switch:game run forceload add -5977 -10000 -5970 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 1 in minecraft:overworld run forceload add -5969 -10000 -5962 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 1 in switch:game run forceload add -5969 -10000 -5962 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 1 in minecraft:overworld run forceload add -5961 -10000 -5954 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 1 in switch:game run forceload add -5961 -10000 -5954 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 1 in minecraft:overworld run forceload add -5953 -10000 -5947 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 1 in switch:game run forceload add -5953 -10000 -5947 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 1 in minecraft:overworld run forceload add -5946 -10000 -5939 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 1 in switch:game run forceload add -5946 -10000 -5939 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 1 in minecraft:overworld run forceload add -5938 -10000 -5931 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 1 in switch:game run forceload add -5938 -10000 -5931 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 1 in minecraft:overworld run forceload add -5930 -10000 -5923 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 1 in switch:game run forceload add -5930 -10000 -5923 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 1 in minecraft:overworld run forceload add -5922 -10000 -5916 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 1 in switch:game run forceload add -5922 -10000 -5916 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 1 in minecraft:overworld run forceload add -5915 -10000 -5908 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 1 in switch:game run forceload add -5915 -10000 -5908 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 1 in minecraft:overworld run forceload add -5907 -10000 -5900 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 1 in switch:game run forceload add -5907 -10000 -5900 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 1 in minecraft:overworld run forceload add -5899 -10000 -5892 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 1 in switch:game run forceload add -5899 -10000 -5892 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 1 in minecraft:overworld run forceload add -5891 -10000 -5885 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 1 in switch:game run forceload add -5891 -10000 -5885 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 1 in minecraft:overworld run forceload add -5884 -10000 -5877 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 1 in switch:game run forceload add -5884 -10000 -5877 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 1 in minecraft:overworld run forceload add -5876 -10000 -5868 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 1 in switch:game run forceload add -5876 -10000 -5868 -9835

execute if score #rg_stardust_boss_zone_nether switch.data matches 1 run scoreboard players set #rg_stardust_boss_zone_nether_y switch.data 100
execute if score #rg_stardust_boss_zone_nether switch.data matches 1 run scoreboard players set #rg_stardust_boss_zone_nether_mod switch.data 0
execute if score #rg_stardust_boss_zone_nether switch.data matches ..2193 summon marker run function switch:maps/survival/stardust_boss_zone_nether/regeneration_on_marker

execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. in switch:game run kill @e[type=item,x=-5934,y=100,z=-9917,distance=..1000]
execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. run data remove storage switch:maps to_regenerate.stardust_boss_zone_nether

execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. in minecraft:overworld run forceload remove -6000 -10000 -5993 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. in switch:game run forceload remove -6000 -10000 -5993 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. in minecraft:overworld run forceload remove -5992 -10000 -5985 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. in switch:game run forceload remove -5992 -10000 -5985 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. in minecraft:overworld run forceload remove -5984 -10000 -5978 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. in switch:game run forceload remove -5984 -10000 -5978 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. in minecraft:overworld run forceload remove -5977 -10000 -5970 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. in switch:game run forceload remove -5977 -10000 -5970 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. in minecraft:overworld run forceload remove -5969 -10000 -5962 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. in switch:game run forceload remove -5969 -10000 -5962 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. in minecraft:overworld run forceload remove -5961 -10000 -5954 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. in switch:game run forceload remove -5961 -10000 -5954 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. in minecraft:overworld run forceload remove -5953 -10000 -5947 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. in switch:game run forceload remove -5953 -10000 -5947 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. in minecraft:overworld run forceload remove -5946 -10000 -5939 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. in switch:game run forceload remove -5946 -10000 -5939 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. in minecraft:overworld run forceload remove -5938 -10000 -5931 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. in switch:game run forceload remove -5938 -10000 -5931 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. in minecraft:overworld run forceload remove -5930 -10000 -5923 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. in switch:game run forceload remove -5930 -10000 -5923 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. in minecraft:overworld run forceload remove -5922 -10000 -5916 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. in switch:game run forceload remove -5922 -10000 -5916 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. in minecraft:overworld run forceload remove -5915 -10000 -5908 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. in switch:game run forceload remove -5915 -10000 -5908 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. in minecraft:overworld run forceload remove -5907 -10000 -5900 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. in switch:game run forceload remove -5907 -10000 -5900 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. in minecraft:overworld run forceload remove -5899 -10000 -5892 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. in switch:game run forceload remove -5899 -10000 -5892 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. in minecraft:overworld run forceload remove -5891 -10000 -5885 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. in switch:game run forceload remove -5891 -10000 -5885 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. in minecraft:overworld run forceload remove -5884 -10000 -5877 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. in switch:game run forceload remove -5884 -10000 -5877 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. in minecraft:overworld run forceload remove -5876 -10000 -5868 -9835
execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. in switch:game run forceload remove -5876 -10000 -5868 -9835

execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Stardust Boss Zone Nether","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"1","color":"#FFA600"},{"text":"m","color":"#FFE60A"},{"text":"49","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. run function switch:engine/log_message/apply {message:"Map `Stardust Boss Zone Nether` just regenerated!"}

execute if score #rg_stardust_boss_zone_nether switch.data matches 2194.. run scoreboard players reset #rg_stardust_boss_zone_nether switch.data
execute if score #rg_stardust_boss_zone_nether switch.data matches 1.. run schedule function switch:maps/survival/stardust_boss_zone_nether/regenerate 1t

