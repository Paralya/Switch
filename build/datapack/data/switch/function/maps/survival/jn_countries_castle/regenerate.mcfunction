
#> switch:maps/survival/jn_countries_castle/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/jn_countries_castle/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_jn_countries_castle switch.data 1
execute if score #rg_jn_countries_castle switch.data matches 1 run data modify storage switch:maps to_regenerate.jn_countries_castle set value 2b
execute if score #rg_jn_countries_castle switch.data matches 1 in minecraft:overworld run forceload add -2000 10000 -1992 10120
execute if score #rg_jn_countries_castle switch.data matches 1 in switch:game run forceload add -2000 10000 -1992 10120
execute if score #rg_jn_countries_castle switch.data matches 1 in minecraft:overworld run forceload add -1991 10000 -1983 10120
execute if score #rg_jn_countries_castle switch.data matches 1 in switch:game run forceload add -1991 10000 -1983 10120
execute if score #rg_jn_countries_castle switch.data matches 1 in minecraft:overworld run forceload add -1982 10000 -1973 10120
execute if score #rg_jn_countries_castle switch.data matches 1 in switch:game run forceload add -1982 10000 -1973 10120
execute if score #rg_jn_countries_castle switch.data matches 1 in minecraft:overworld run forceload add -1972 10000 -1964 10120
execute if score #rg_jn_countries_castle switch.data matches 1 in switch:game run forceload add -1972 10000 -1964 10120
execute if score #rg_jn_countries_castle switch.data matches 1 in minecraft:overworld run forceload add -1963 10000 -1955 10120
execute if score #rg_jn_countries_castle switch.data matches 1 in switch:game run forceload add -1963 10000 -1955 10120
execute if score #rg_jn_countries_castle switch.data matches 1 in minecraft:overworld run forceload add -1954 10000 -1946 10120
execute if score #rg_jn_countries_castle switch.data matches 1 in switch:game run forceload add -1954 10000 -1946 10120
execute if score #rg_jn_countries_castle switch.data matches 1 in minecraft:overworld run forceload add -1945 10000 -1936 10120
execute if score #rg_jn_countries_castle switch.data matches 1 in switch:game run forceload add -1945 10000 -1936 10120
execute if score #rg_jn_countries_castle switch.data matches 1 in minecraft:overworld run forceload add -1935 10000 -1927 10120
execute if score #rg_jn_countries_castle switch.data matches 1 in switch:game run forceload add -1935 10000 -1927 10120
execute if score #rg_jn_countries_castle switch.data matches 1 in minecraft:overworld run forceload add -1926 10000 -1918 10120
execute if score #rg_jn_countries_castle switch.data matches 1 in switch:game run forceload add -1926 10000 -1918 10120
execute if score #rg_jn_countries_castle switch.data matches 1 in minecraft:overworld run forceload add -1917 10000 -1909 10120
execute if score #rg_jn_countries_castle switch.data matches 1 in switch:game run forceload add -1917 10000 -1909 10120
execute if score #rg_jn_countries_castle switch.data matches 1 in minecraft:overworld run forceload add -1908 10000 -1899 10120
execute if score #rg_jn_countries_castle switch.data matches 1 in switch:game run forceload add -1908 10000 -1899 10120
execute if score #rg_jn_countries_castle switch.data matches 1 in minecraft:overworld run forceload add -1898 10000 -1890 10120
execute if score #rg_jn_countries_castle switch.data matches 1 in switch:game run forceload add -1898 10000 -1890 10120
execute if score #rg_jn_countries_castle switch.data matches 1 in minecraft:overworld run forceload add -1889 10000 -1880 10120
execute if score #rg_jn_countries_castle switch.data matches 1 in switch:game run forceload add -1889 10000 -1880 10120

execute if score #rg_jn_countries_castle switch.data matches 1 run scoreboard players set #rg_jn_countries_castle_y switch.data 100
execute if score #rg_jn_countries_castle switch.data matches 1 run scoreboard players set #rg_jn_countries_castle_mod switch.data 0
execute if score #rg_jn_countries_castle switch.data matches ..572 summon marker run function switch:maps/survival/jn_countries_castle/regeneration_on_marker

execute if score #rg_jn_countries_castle switch.data matches 573.. in switch:game run kill @e[type=item,x=-1940,y=100,z=10060,distance=..1000]
execute if score #rg_jn_countries_castle switch.data matches 573.. run data remove storage switch:maps to_regenerate.jn_countries_castle

execute if score #rg_jn_countries_castle switch.data matches 573.. in minecraft:overworld run forceload remove -2000 10000 -1992 10120
execute if score #rg_jn_countries_castle switch.data matches 573.. in switch:game run forceload remove -2000 10000 -1992 10120
execute if score #rg_jn_countries_castle switch.data matches 573.. in minecraft:overworld run forceload remove -1991 10000 -1983 10120
execute if score #rg_jn_countries_castle switch.data matches 573.. in switch:game run forceload remove -1991 10000 -1983 10120
execute if score #rg_jn_countries_castle switch.data matches 573.. in minecraft:overworld run forceload remove -1982 10000 -1973 10120
execute if score #rg_jn_countries_castle switch.data matches 573.. in switch:game run forceload remove -1982 10000 -1973 10120
execute if score #rg_jn_countries_castle switch.data matches 573.. in minecraft:overworld run forceload remove -1972 10000 -1964 10120
execute if score #rg_jn_countries_castle switch.data matches 573.. in switch:game run forceload remove -1972 10000 -1964 10120
execute if score #rg_jn_countries_castle switch.data matches 573.. in minecraft:overworld run forceload remove -1963 10000 -1955 10120
execute if score #rg_jn_countries_castle switch.data matches 573.. in switch:game run forceload remove -1963 10000 -1955 10120
execute if score #rg_jn_countries_castle switch.data matches 573.. in minecraft:overworld run forceload remove -1954 10000 -1946 10120
execute if score #rg_jn_countries_castle switch.data matches 573.. in switch:game run forceload remove -1954 10000 -1946 10120
execute if score #rg_jn_countries_castle switch.data matches 573.. in minecraft:overworld run forceload remove -1945 10000 -1936 10120
execute if score #rg_jn_countries_castle switch.data matches 573.. in switch:game run forceload remove -1945 10000 -1936 10120
execute if score #rg_jn_countries_castle switch.data matches 573.. in minecraft:overworld run forceload remove -1935 10000 -1927 10120
execute if score #rg_jn_countries_castle switch.data matches 573.. in switch:game run forceload remove -1935 10000 -1927 10120
execute if score #rg_jn_countries_castle switch.data matches 573.. in minecraft:overworld run forceload remove -1926 10000 -1918 10120
execute if score #rg_jn_countries_castle switch.data matches 573.. in switch:game run forceload remove -1926 10000 -1918 10120
execute if score #rg_jn_countries_castle switch.data matches 573.. in minecraft:overworld run forceload remove -1917 10000 -1909 10120
execute if score #rg_jn_countries_castle switch.data matches 573.. in switch:game run forceload remove -1917 10000 -1909 10120
execute if score #rg_jn_countries_castle switch.data matches 573.. in minecraft:overworld run forceload remove -1908 10000 -1899 10120
execute if score #rg_jn_countries_castle switch.data matches 573.. in switch:game run forceload remove -1908 10000 -1899 10120
execute if score #rg_jn_countries_castle switch.data matches 573.. in minecraft:overworld run forceload remove -1898 10000 -1890 10120
execute if score #rg_jn_countries_castle switch.data matches 573.. in switch:game run forceload remove -1898 10000 -1890 10120
execute if score #rg_jn_countries_castle switch.data matches 573.. in minecraft:overworld run forceload remove -1889 10000 -1880 10120
execute if score #rg_jn_countries_castle switch.data matches 573.. in switch:game run forceload remove -1889 10000 -1880 10120

execute if score #rg_jn_countries_castle switch.data matches 573.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Countries Castle","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"28","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_jn_countries_castle switch.data matches 573.. run function switch:engine/log_message/apply {message:"Map `Countries Castle` just regenerated!"}

execute if score #rg_jn_countries_castle switch.data matches 573.. run scoreboard players reset #rg_jn_countries_castle switch.data
execute if score #rg_jn_countries_castle switch.data matches 1.. run schedule function switch:maps/survival/jn_countries_castle/regenerate 1t

