
#> switch:maps/survival/scartmania/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/scartmania/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_scartmania switch.data 1
execute if score #rg_scartmania switch.data matches 1 run data modify storage switch:maps to_regenerate.scartmania set value 2b
execute if score #rg_scartmania switch.data matches 1 in minecraft:overworld run forceload add 2000 -8000 2006 -7812
execute if score #rg_scartmania switch.data matches 1 in switch:game run forceload add 2000 -8000 2006 -7812
execute if score #rg_scartmania switch.data matches 1 in minecraft:overworld run forceload add 2007 -8000 2014 -7812
execute if score #rg_scartmania switch.data matches 1 in switch:game run forceload add 2007 -8000 2014 -7812
execute if score #rg_scartmania switch.data matches 1 in minecraft:overworld run forceload add 2015 -8000 2021 -7812
execute if score #rg_scartmania switch.data matches 1 in switch:game run forceload add 2015 -8000 2021 -7812
execute if score #rg_scartmania switch.data matches 1 in minecraft:overworld run forceload add 2022 -8000 2028 -7812
execute if score #rg_scartmania switch.data matches 1 in switch:game run forceload add 2022 -8000 2028 -7812
execute if score #rg_scartmania switch.data matches 1 in minecraft:overworld run forceload add 2029 -8000 2035 -7812
execute if score #rg_scartmania switch.data matches 1 in switch:game run forceload add 2029 -8000 2035 -7812
execute if score #rg_scartmania switch.data matches 1 in minecraft:overworld run forceload add 2036 -8000 2043 -7812
execute if score #rg_scartmania switch.data matches 1 in switch:game run forceload add 2036 -8000 2043 -7812
execute if score #rg_scartmania switch.data matches 1 in minecraft:overworld run forceload add 2044 -8000 2050 -7812
execute if score #rg_scartmania switch.data matches 1 in switch:game run forceload add 2044 -8000 2050 -7812
execute if score #rg_scartmania switch.data matches 1 in minecraft:overworld run forceload add 2051 -8000 2057 -7812
execute if score #rg_scartmania switch.data matches 1 in switch:game run forceload add 2051 -8000 2057 -7812
execute if score #rg_scartmania switch.data matches 1 in minecraft:overworld run forceload add 2058 -8000 2064 -7812
execute if score #rg_scartmania switch.data matches 1 in switch:game run forceload add 2058 -8000 2064 -7812
execute if score #rg_scartmania switch.data matches 1 in minecraft:overworld run forceload add 2065 -8000 2072 -7812
execute if score #rg_scartmania switch.data matches 1 in switch:game run forceload add 2065 -8000 2072 -7812
execute if score #rg_scartmania switch.data matches 1 in minecraft:overworld run forceload add 2073 -8000 2079 -7812
execute if score #rg_scartmania switch.data matches 1 in switch:game run forceload add 2073 -8000 2079 -7812
execute if score #rg_scartmania switch.data matches 1 in minecraft:overworld run forceload add 2080 -8000 2086 -7812
execute if score #rg_scartmania switch.data matches 1 in switch:game run forceload add 2080 -8000 2086 -7812
execute if score #rg_scartmania switch.data matches 1 in minecraft:overworld run forceload add 2087 -8000 2094 -7812
execute if score #rg_scartmania switch.data matches 1 in switch:game run forceload add 2087 -8000 2094 -7812
execute if score #rg_scartmania switch.data matches 1 in minecraft:overworld run forceload add 2095 -8000 2101 -7812
execute if score #rg_scartmania switch.data matches 1 in switch:game run forceload add 2095 -8000 2101 -7812
execute if score #rg_scartmania switch.data matches 1 in minecraft:overworld run forceload add 2102 -8000 2108 -7812
execute if score #rg_scartmania switch.data matches 1 in switch:game run forceload add 2102 -8000 2108 -7812
execute if score #rg_scartmania switch.data matches 1 in minecraft:overworld run forceload add 2109 -8000 2115 -7812
execute if score #rg_scartmania switch.data matches 1 in switch:game run forceload add 2109 -8000 2115 -7812
execute if score #rg_scartmania switch.data matches 1 in minecraft:overworld run forceload add 2116 -8000 2123 -7812
execute if score #rg_scartmania switch.data matches 1 in switch:game run forceload add 2116 -8000 2123 -7812
execute if score #rg_scartmania switch.data matches 1 in minecraft:overworld run forceload add 2124 -8000 2130 -7812
execute if score #rg_scartmania switch.data matches 1 in switch:game run forceload add 2124 -8000 2130 -7812
execute if score #rg_scartmania switch.data matches 1 in minecraft:overworld run forceload add 2131 -8000 2137 -7812
execute if score #rg_scartmania switch.data matches 1 in switch:game run forceload add 2131 -8000 2137 -7812
execute if score #rg_scartmania switch.data matches 1 in minecraft:overworld run forceload add 2138 -8000 2144 -7812
execute if score #rg_scartmania switch.data matches 1 in switch:game run forceload add 2138 -8000 2144 -7812
execute if score #rg_scartmania switch.data matches 1 in minecraft:overworld run forceload add 2145 -8000 2152 -7812
execute if score #rg_scartmania switch.data matches 1 in switch:game run forceload add 2145 -8000 2152 -7812
execute if score #rg_scartmania switch.data matches 1 in minecraft:overworld run forceload add 2153 -8000 2160 -7812
execute if score #rg_scartmania switch.data matches 1 in switch:game run forceload add 2153 -8000 2160 -7812

execute if score #rg_scartmania switch.data matches 1 run scoreboard players set #rg_scartmania_y switch.data 100
execute if score #rg_scartmania switch.data matches 1 run scoreboard players set #rg_scartmania_mod switch.data 0
execute if score #rg_scartmania switch.data matches ..2024 summon marker run function switch:maps/survival/scartmania/regeneration_on_marker

execute if score #rg_scartmania switch.data matches 2025.. in switch:game run kill @e[type=item,x=2080,y=100,z=-7906,distance=..1000]
execute if score #rg_scartmania switch.data matches 2025.. run data remove storage switch:maps to_regenerate.scartmania

execute if score #rg_scartmania switch.data matches 2025.. in minecraft:overworld run forceload remove 2000 -8000 2006 -7812
execute if score #rg_scartmania switch.data matches 2025.. in switch:game run forceload remove 2000 -8000 2006 -7812
execute if score #rg_scartmania switch.data matches 2025.. in minecraft:overworld run forceload remove 2007 -8000 2014 -7812
execute if score #rg_scartmania switch.data matches 2025.. in switch:game run forceload remove 2007 -8000 2014 -7812
execute if score #rg_scartmania switch.data matches 2025.. in minecraft:overworld run forceload remove 2015 -8000 2021 -7812
execute if score #rg_scartmania switch.data matches 2025.. in switch:game run forceload remove 2015 -8000 2021 -7812
execute if score #rg_scartmania switch.data matches 2025.. in minecraft:overworld run forceload remove 2022 -8000 2028 -7812
execute if score #rg_scartmania switch.data matches 2025.. in switch:game run forceload remove 2022 -8000 2028 -7812
execute if score #rg_scartmania switch.data matches 2025.. in minecraft:overworld run forceload remove 2029 -8000 2035 -7812
execute if score #rg_scartmania switch.data matches 2025.. in switch:game run forceload remove 2029 -8000 2035 -7812
execute if score #rg_scartmania switch.data matches 2025.. in minecraft:overworld run forceload remove 2036 -8000 2043 -7812
execute if score #rg_scartmania switch.data matches 2025.. in switch:game run forceload remove 2036 -8000 2043 -7812
execute if score #rg_scartmania switch.data matches 2025.. in minecraft:overworld run forceload remove 2044 -8000 2050 -7812
execute if score #rg_scartmania switch.data matches 2025.. in switch:game run forceload remove 2044 -8000 2050 -7812
execute if score #rg_scartmania switch.data matches 2025.. in minecraft:overworld run forceload remove 2051 -8000 2057 -7812
execute if score #rg_scartmania switch.data matches 2025.. in switch:game run forceload remove 2051 -8000 2057 -7812
execute if score #rg_scartmania switch.data matches 2025.. in minecraft:overworld run forceload remove 2058 -8000 2064 -7812
execute if score #rg_scartmania switch.data matches 2025.. in switch:game run forceload remove 2058 -8000 2064 -7812
execute if score #rg_scartmania switch.data matches 2025.. in minecraft:overworld run forceload remove 2065 -8000 2072 -7812
execute if score #rg_scartmania switch.data matches 2025.. in switch:game run forceload remove 2065 -8000 2072 -7812
execute if score #rg_scartmania switch.data matches 2025.. in minecraft:overworld run forceload remove 2073 -8000 2079 -7812
execute if score #rg_scartmania switch.data matches 2025.. in switch:game run forceload remove 2073 -8000 2079 -7812
execute if score #rg_scartmania switch.data matches 2025.. in minecraft:overworld run forceload remove 2080 -8000 2086 -7812
execute if score #rg_scartmania switch.data matches 2025.. in switch:game run forceload remove 2080 -8000 2086 -7812
execute if score #rg_scartmania switch.data matches 2025.. in minecraft:overworld run forceload remove 2087 -8000 2094 -7812
execute if score #rg_scartmania switch.data matches 2025.. in switch:game run forceload remove 2087 -8000 2094 -7812
execute if score #rg_scartmania switch.data matches 2025.. in minecraft:overworld run forceload remove 2095 -8000 2101 -7812
execute if score #rg_scartmania switch.data matches 2025.. in switch:game run forceload remove 2095 -8000 2101 -7812
execute if score #rg_scartmania switch.data matches 2025.. in minecraft:overworld run forceload remove 2102 -8000 2108 -7812
execute if score #rg_scartmania switch.data matches 2025.. in switch:game run forceload remove 2102 -8000 2108 -7812
execute if score #rg_scartmania switch.data matches 2025.. in minecraft:overworld run forceload remove 2109 -8000 2115 -7812
execute if score #rg_scartmania switch.data matches 2025.. in switch:game run forceload remove 2109 -8000 2115 -7812
execute if score #rg_scartmania switch.data matches 2025.. in minecraft:overworld run forceload remove 2116 -8000 2123 -7812
execute if score #rg_scartmania switch.data matches 2025.. in switch:game run forceload remove 2116 -8000 2123 -7812
execute if score #rg_scartmania switch.data matches 2025.. in minecraft:overworld run forceload remove 2124 -8000 2130 -7812
execute if score #rg_scartmania switch.data matches 2025.. in switch:game run forceload remove 2124 -8000 2130 -7812
execute if score #rg_scartmania switch.data matches 2025.. in minecraft:overworld run forceload remove 2131 -8000 2137 -7812
execute if score #rg_scartmania switch.data matches 2025.. in switch:game run forceload remove 2131 -8000 2137 -7812
execute if score #rg_scartmania switch.data matches 2025.. in minecraft:overworld run forceload remove 2138 -8000 2144 -7812
execute if score #rg_scartmania switch.data matches 2025.. in switch:game run forceload remove 2138 -8000 2144 -7812
execute if score #rg_scartmania switch.data matches 2025.. in minecraft:overworld run forceload remove 2145 -8000 2152 -7812
execute if score #rg_scartmania switch.data matches 2025.. in switch:game run forceload remove 2145 -8000 2152 -7812
execute if score #rg_scartmania switch.data matches 2025.. in minecraft:overworld run forceload remove 2153 -8000 2160 -7812
execute if score #rg_scartmania switch.data matches 2025.. in switch:game run forceload remove 2153 -8000 2160 -7812

execute if score #rg_scartmania switch.data matches 2025.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Scartmania","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"1","color":"#FFA600"},{"text":"m","color":"#FFE60A"},{"text":"41","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_scartmania switch.data matches 2025.. run function switch:engine/log_message/apply {message:"Map `Scartmania` just regenerated!"}

execute if score #rg_scartmania switch.data matches 2025.. run scoreboard players reset #rg_scartmania switch.data
execute if score #rg_scartmania switch.data matches 1.. run schedule function switch:maps/survival/scartmania/regenerate 1t

