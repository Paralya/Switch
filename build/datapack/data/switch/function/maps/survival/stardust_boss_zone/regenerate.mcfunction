
#> switch:maps/survival/stardust_boss_zone/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/stardust_boss_zone/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_stardust_boss_zone switch.data 1
execute if score #rg_stardust_boss_zone switch.data matches 1 run data modify storage switch:maps to_regenerate.stardust_boss_zone set value 2b
execute if score #rg_stardust_boss_zone switch.data matches 1 in minecraft:overworld run forceload add -8000 -10000 -7993 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1 in switch:game run forceload add -8000 -10000 -7993 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1 in minecraft:overworld run forceload add -7992 -10000 -7985 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1 in switch:game run forceload add -7992 -10000 -7985 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1 in minecraft:overworld run forceload add -7984 -10000 -7978 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1 in switch:game run forceload add -7984 -10000 -7978 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1 in minecraft:overworld run forceload add -7977 -10000 -7970 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1 in switch:game run forceload add -7977 -10000 -7970 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1 in minecraft:overworld run forceload add -7969 -10000 -7962 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1 in switch:game run forceload add -7969 -10000 -7962 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1 in minecraft:overworld run forceload add -7961 -10000 -7954 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1 in switch:game run forceload add -7961 -10000 -7954 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1 in minecraft:overworld run forceload add -7953 -10000 -7947 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1 in switch:game run forceload add -7953 -10000 -7947 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1 in minecraft:overworld run forceload add -7946 -10000 -7939 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1 in switch:game run forceload add -7946 -10000 -7939 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1 in minecraft:overworld run forceload add -7938 -10000 -7931 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1 in switch:game run forceload add -7938 -10000 -7931 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1 in minecraft:overworld run forceload add -7930 -10000 -7923 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1 in switch:game run forceload add -7930 -10000 -7923 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1 in minecraft:overworld run forceload add -7922 -10000 -7916 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1 in switch:game run forceload add -7922 -10000 -7916 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1 in minecraft:overworld run forceload add -7915 -10000 -7908 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1 in switch:game run forceload add -7915 -10000 -7908 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1 in minecraft:overworld run forceload add -7907 -10000 -7900 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1 in switch:game run forceload add -7907 -10000 -7900 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1 in minecraft:overworld run forceload add -7899 -10000 -7892 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1 in switch:game run forceload add -7899 -10000 -7892 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1 in minecraft:overworld run forceload add -7891 -10000 -7885 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1 in switch:game run forceload add -7891 -10000 -7885 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1 in minecraft:overworld run forceload add -7884 -10000 -7877 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1 in switch:game run forceload add -7884 -10000 -7877 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1 in minecraft:overworld run forceload add -7876 -10000 -7868 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1 in switch:game run forceload add -7876 -10000 -7868 -9835

execute if score #rg_stardust_boss_zone switch.data matches 1 run scoreboard players set #rg_stardust_boss_zone_y switch.data 100
execute if score #rg_stardust_boss_zone switch.data matches 1 run scoreboard players set #rg_stardust_boss_zone_mod switch.data 0
execute if score #rg_stardust_boss_zone switch.data matches ..1938 summon marker run function switch:maps/survival/stardust_boss_zone/regeneration_on_marker

execute if score #rg_stardust_boss_zone switch.data matches 1939.. in switch:game run kill @e[type=item,x=-7934,y=100,z=-9917,distance=..1000]
execute if score #rg_stardust_boss_zone switch.data matches 1939.. run data remove storage switch:maps to_regenerate.stardust_boss_zone

execute if score #rg_stardust_boss_zone switch.data matches 1939.. in minecraft:overworld run forceload remove -8000 -10000 -7993 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1939.. in switch:game run forceload remove -8000 -10000 -7993 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1939.. in minecraft:overworld run forceload remove -7992 -10000 -7985 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1939.. in switch:game run forceload remove -7992 -10000 -7985 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1939.. in minecraft:overworld run forceload remove -7984 -10000 -7978 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1939.. in switch:game run forceload remove -7984 -10000 -7978 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1939.. in minecraft:overworld run forceload remove -7977 -10000 -7970 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1939.. in switch:game run forceload remove -7977 -10000 -7970 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1939.. in minecraft:overworld run forceload remove -7969 -10000 -7962 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1939.. in switch:game run forceload remove -7969 -10000 -7962 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1939.. in minecraft:overworld run forceload remove -7961 -10000 -7954 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1939.. in switch:game run forceload remove -7961 -10000 -7954 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1939.. in minecraft:overworld run forceload remove -7953 -10000 -7947 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1939.. in switch:game run forceload remove -7953 -10000 -7947 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1939.. in minecraft:overworld run forceload remove -7946 -10000 -7939 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1939.. in switch:game run forceload remove -7946 -10000 -7939 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1939.. in minecraft:overworld run forceload remove -7938 -10000 -7931 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1939.. in switch:game run forceload remove -7938 -10000 -7931 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1939.. in minecraft:overworld run forceload remove -7930 -10000 -7923 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1939.. in switch:game run forceload remove -7930 -10000 -7923 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1939.. in minecraft:overworld run forceload remove -7922 -10000 -7916 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1939.. in switch:game run forceload remove -7922 -10000 -7916 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1939.. in minecraft:overworld run forceload remove -7915 -10000 -7908 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1939.. in switch:game run forceload remove -7915 -10000 -7908 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1939.. in minecraft:overworld run forceload remove -7907 -10000 -7900 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1939.. in switch:game run forceload remove -7907 -10000 -7900 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1939.. in minecraft:overworld run forceload remove -7899 -10000 -7892 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1939.. in switch:game run forceload remove -7899 -10000 -7892 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1939.. in minecraft:overworld run forceload remove -7891 -10000 -7885 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1939.. in switch:game run forceload remove -7891 -10000 -7885 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1939.. in minecraft:overworld run forceload remove -7884 -10000 -7877 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1939.. in switch:game run forceload remove -7884 -10000 -7877 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1939.. in minecraft:overworld run forceload remove -7876 -10000 -7868 -9835
execute if score #rg_stardust_boss_zone switch.data matches 1939.. in switch:game run forceload remove -7876 -10000 -7868 -9835

execute if score #rg_stardust_boss_zone switch.data matches 1939.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Stardust Boss Zone","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"1","color":"#FFA600"},{"text":"m","color":"#FFE60A"},{"text":"36","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_stardust_boss_zone switch.data matches 1939.. run function switch:engine/log_message/apply {message:"Map `Stardust Boss Zone` just regenerated!"}

execute if score #rg_stardust_boss_zone switch.data matches 1939.. run scoreboard players reset #rg_stardust_boss_zone switch.data
execute if score #rg_stardust_boss_zone switch.data matches 1.. run schedule function switch:maps/survival/stardust_boss_zone/regenerate 1t

