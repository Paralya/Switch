
#> switch:maps/survival/mushroom_plains/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/mushroom_plains/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_mushroom_plains switch.data 1
execute if score #rg_mushroom_plains switch.data matches 1 run data modify storage switch:maps to_regenerate.mushroom_plains set value 2b
execute if score #rg_mushroom_plains switch.data matches 1 in minecraft:overworld run forceload add -2000 -4000 -1992 -3878
execute if score #rg_mushroom_plains switch.data matches 1 in switch:game run forceload add -2000 -4000 -1992 -3878
execute if score #rg_mushroom_plains switch.data matches 1 in minecraft:overworld run forceload add -1991 -4000 -1982 -3878
execute if score #rg_mushroom_plains switch.data matches 1 in switch:game run forceload add -1991 -4000 -1982 -3878
execute if score #rg_mushroom_plains switch.data matches 1 in minecraft:overworld run forceload add -1981 -4000 -1973 -3878
execute if score #rg_mushroom_plains switch.data matches 1 in switch:game run forceload add -1981 -4000 -1973 -3878
execute if score #rg_mushroom_plains switch.data matches 1 in minecraft:overworld run forceload add -1972 -4000 -1963 -3878
execute if score #rg_mushroom_plains switch.data matches 1 in switch:game run forceload add -1972 -4000 -1963 -3878
execute if score #rg_mushroom_plains switch.data matches 1 in minecraft:overworld run forceload add -1962 -4000 -1954 -3878
execute if score #rg_mushroom_plains switch.data matches 1 in switch:game run forceload add -1962 -4000 -1954 -3878
execute if score #rg_mushroom_plains switch.data matches 1 in minecraft:overworld run forceload add -1953 -4000 -1945 -3878
execute if score #rg_mushroom_plains switch.data matches 1 in switch:game run forceload add -1953 -4000 -1945 -3878
execute if score #rg_mushroom_plains switch.data matches 1 in minecraft:overworld run forceload add -1944 -4000 -1935 -3878
execute if score #rg_mushroom_plains switch.data matches 1 in switch:game run forceload add -1944 -4000 -1935 -3878
execute if score #rg_mushroom_plains switch.data matches 1 in minecraft:overworld run forceload add -1934 -4000 -1926 -3878
execute if score #rg_mushroom_plains switch.data matches 1 in switch:game run forceload add -1934 -4000 -1926 -3878
execute if score #rg_mushroom_plains switch.data matches 1 in minecraft:overworld run forceload add -1925 -4000 -1917 -3878
execute if score #rg_mushroom_plains switch.data matches 1 in switch:game run forceload add -1925 -4000 -1917 -3878
execute if score #rg_mushroom_plains switch.data matches 1 in minecraft:overworld run forceload add -1916 -4000 -1907 -3878
execute if score #rg_mushroom_plains switch.data matches 1 in switch:game run forceload add -1916 -4000 -1907 -3878
execute if score #rg_mushroom_plains switch.data matches 1 in minecraft:overworld run forceload add -1906 -4000 -1898 -3878
execute if score #rg_mushroom_plains switch.data matches 1 in switch:game run forceload add -1906 -4000 -1898 -3878
execute if score #rg_mushroom_plains switch.data matches 1 in minecraft:overworld run forceload add -1897 -4000 -1888 -3878
execute if score #rg_mushroom_plains switch.data matches 1 in switch:game run forceload add -1897 -4000 -1888 -3878
execute if score #rg_mushroom_plains switch.data matches 1 in minecraft:overworld run forceload add -1887 -4000 -1878 -3878
execute if score #rg_mushroom_plains switch.data matches 1 in switch:game run forceload add -1887 -4000 -1878 -3878

execute if score #rg_mushroom_plains switch.data matches 1 run scoreboard players set #rg_mushroom_plains_y switch.data 100
execute if score #rg_mushroom_plains switch.data matches 1 run scoreboard players set #rg_mushroom_plains_mod switch.data 0
execute if score #rg_mushroom_plains switch.data matches ..676 summon marker run function switch:maps/survival/mushroom_plains/regeneration_on_marker

execute if score #rg_mushroom_plains switch.data matches 677.. in switch:game run kill @e[type=item,x=-1939,y=100,z=-3939,distance=..1000]
execute if score #rg_mushroom_plains switch.data matches 677.. run data remove storage switch:maps to_regenerate.mushroom_plains

execute if score #rg_mushroom_plains switch.data matches 677.. in minecraft:overworld run forceload remove -2000 -4000 -1992 -3878
execute if score #rg_mushroom_plains switch.data matches 677.. in switch:game run forceload remove -2000 -4000 -1992 -3878
execute if score #rg_mushroom_plains switch.data matches 677.. in minecraft:overworld run forceload remove -1991 -4000 -1982 -3878
execute if score #rg_mushroom_plains switch.data matches 677.. in switch:game run forceload remove -1991 -4000 -1982 -3878
execute if score #rg_mushroom_plains switch.data matches 677.. in minecraft:overworld run forceload remove -1981 -4000 -1973 -3878
execute if score #rg_mushroom_plains switch.data matches 677.. in switch:game run forceload remove -1981 -4000 -1973 -3878
execute if score #rg_mushroom_plains switch.data matches 677.. in minecraft:overworld run forceload remove -1972 -4000 -1963 -3878
execute if score #rg_mushroom_plains switch.data matches 677.. in switch:game run forceload remove -1972 -4000 -1963 -3878
execute if score #rg_mushroom_plains switch.data matches 677.. in minecraft:overworld run forceload remove -1962 -4000 -1954 -3878
execute if score #rg_mushroom_plains switch.data matches 677.. in switch:game run forceload remove -1962 -4000 -1954 -3878
execute if score #rg_mushroom_plains switch.data matches 677.. in minecraft:overworld run forceload remove -1953 -4000 -1945 -3878
execute if score #rg_mushroom_plains switch.data matches 677.. in switch:game run forceload remove -1953 -4000 -1945 -3878
execute if score #rg_mushroom_plains switch.data matches 677.. in minecraft:overworld run forceload remove -1944 -4000 -1935 -3878
execute if score #rg_mushroom_plains switch.data matches 677.. in switch:game run forceload remove -1944 -4000 -1935 -3878
execute if score #rg_mushroom_plains switch.data matches 677.. in minecraft:overworld run forceload remove -1934 -4000 -1926 -3878
execute if score #rg_mushroom_plains switch.data matches 677.. in switch:game run forceload remove -1934 -4000 -1926 -3878
execute if score #rg_mushroom_plains switch.data matches 677.. in minecraft:overworld run forceload remove -1925 -4000 -1917 -3878
execute if score #rg_mushroom_plains switch.data matches 677.. in switch:game run forceload remove -1925 -4000 -1917 -3878
execute if score #rg_mushroom_plains switch.data matches 677.. in minecraft:overworld run forceload remove -1916 -4000 -1907 -3878
execute if score #rg_mushroom_plains switch.data matches 677.. in switch:game run forceload remove -1916 -4000 -1907 -3878
execute if score #rg_mushroom_plains switch.data matches 677.. in minecraft:overworld run forceload remove -1906 -4000 -1898 -3878
execute if score #rg_mushroom_plains switch.data matches 677.. in switch:game run forceload remove -1906 -4000 -1898 -3878
execute if score #rg_mushroom_plains switch.data matches 677.. in minecraft:overworld run forceload remove -1897 -4000 -1888 -3878
execute if score #rg_mushroom_plains switch.data matches 677.. in switch:game run forceload remove -1897 -4000 -1888 -3878
execute if score #rg_mushroom_plains switch.data matches 677.. in minecraft:overworld run forceload remove -1887 -4000 -1878 -3878
execute if score #rg_mushroom_plains switch.data matches 677.. in switch:game run forceload remove -1887 -4000 -1878 -3878

execute if score #rg_mushroom_plains switch.data matches 677.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Mushroom Plains","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"33","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_mushroom_plains switch.data matches 677.. run function switch:engine/log_message/apply {message:"Map `Mushroom Plains` just regenerated!"}

execute if score #rg_mushroom_plains switch.data matches 677.. run scoreboard players reset #rg_mushroom_plains switch.data
execute if score #rg_mushroom_plains switch.data matches 1.. run schedule function switch:maps/survival/mushroom_plains/regenerate 1t

