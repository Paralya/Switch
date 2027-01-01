
#> switch:maps/survival/traitor_original/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/traitor_original/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_traitor_original switch.data 1
execute if score #rg_traitor_original switch.data matches 1 run data modify storage switch:maps to_regenerate.traitor_original set value 2b
execute if score #rg_traitor_original switch.data matches 1 in minecraft:overworld run forceload add 2000 2000 2008 2155
execute if score #rg_traitor_original switch.data matches 1 in switch:game run forceload add 2000 2000 2008 2155
execute if score #rg_traitor_original switch.data matches 1 in minecraft:overworld run forceload add 2009 2000 2017 2155
execute if score #rg_traitor_original switch.data matches 1 in switch:game run forceload add 2009 2000 2017 2155
execute if score #rg_traitor_original switch.data matches 1 in minecraft:overworld run forceload add 2018 2000 2025 2155
execute if score #rg_traitor_original switch.data matches 1 in switch:game run forceload add 2018 2000 2025 2155
execute if score #rg_traitor_original switch.data matches 1 in minecraft:overworld run forceload add 2026 2000 2034 2155
execute if score #rg_traitor_original switch.data matches 1 in switch:game run forceload add 2026 2000 2034 2155
execute if score #rg_traitor_original switch.data matches 1 in minecraft:overworld run forceload add 2035 2000 2043 2155
execute if score #rg_traitor_original switch.data matches 1 in switch:game run forceload add 2035 2000 2043 2155
execute if score #rg_traitor_original switch.data matches 1 in minecraft:overworld run forceload add 2044 2000 2052 2155
execute if score #rg_traitor_original switch.data matches 1 in switch:game run forceload add 2044 2000 2052 2155
execute if score #rg_traitor_original switch.data matches 1 in minecraft:overworld run forceload add 2053 2000 2060 2155
execute if score #rg_traitor_original switch.data matches 1 in switch:game run forceload add 2053 2000 2060 2155
execute if score #rg_traitor_original switch.data matches 1 in minecraft:overworld run forceload add 2061 2000 2069 2155
execute if score #rg_traitor_original switch.data matches 1 in switch:game run forceload add 2061 2000 2069 2155
execute if score #rg_traitor_original switch.data matches 1 in minecraft:overworld run forceload add 2070 2000 2078 2155
execute if score #rg_traitor_original switch.data matches 1 in switch:game run forceload add 2070 2000 2078 2155
execute if score #rg_traitor_original switch.data matches 1 in minecraft:overworld run forceload add 2079 2000 2087 2155
execute if score #rg_traitor_original switch.data matches 1 in switch:game run forceload add 2079 2000 2087 2155
execute if score #rg_traitor_original switch.data matches 1 in minecraft:overworld run forceload add 2088 2000 2095 2155
execute if score #rg_traitor_original switch.data matches 1 in switch:game run forceload add 2088 2000 2095 2155
execute if score #rg_traitor_original switch.data matches 1 in minecraft:overworld run forceload add 2096 2000 2104 2155
execute if score #rg_traitor_original switch.data matches 1 in switch:game run forceload add 2096 2000 2104 2155
execute if score #rg_traitor_original switch.data matches 1 in minecraft:overworld run forceload add 2105 2000 2113 2155
execute if score #rg_traitor_original switch.data matches 1 in switch:game run forceload add 2105 2000 2113 2155
execute if score #rg_traitor_original switch.data matches 1 in minecraft:overworld run forceload add 2114 2000 2122 2155
execute if score #rg_traitor_original switch.data matches 1 in switch:game run forceload add 2114 2000 2122 2155
execute if score #rg_traitor_original switch.data matches 1 in minecraft:overworld run forceload add 2123 2000 2130 2155
execute if score #rg_traitor_original switch.data matches 1 in switch:game run forceload add 2123 2000 2130 2155
execute if score #rg_traitor_original switch.data matches 1 in minecraft:overworld run forceload add 2131 2000 2139 2155
execute if score #rg_traitor_original switch.data matches 1 in switch:game run forceload add 2131 2000 2139 2155
execute if score #rg_traitor_original switch.data matches 1 in minecraft:overworld run forceload add 2140 2000 2148 2155
execute if score #rg_traitor_original switch.data matches 1 in switch:game run forceload add 2140 2000 2148 2155
execute if score #rg_traitor_original switch.data matches 1 in minecraft:overworld run forceload add 2149 2000 2157 2155
execute if score #rg_traitor_original switch.data matches 1 in switch:game run forceload add 2149 2000 2157 2155
execute if score #rg_traitor_original switch.data matches 1 in minecraft:overworld run forceload add 2158 2000 2165 2155
execute if score #rg_traitor_original switch.data matches 1 in switch:game run forceload add 2158 2000 2165 2155
execute if score #rg_traitor_original switch.data matches 1 in minecraft:overworld run forceload add 2166 2000 2174 2155
execute if score #rg_traitor_original switch.data matches 1 in switch:game run forceload add 2166 2000 2174 2155
execute if score #rg_traitor_original switch.data matches 1 in minecraft:overworld run forceload add 2175 2000 2184 2155
execute if score #rg_traitor_original switch.data matches 1 in switch:game run forceload add 2175 2000 2184 2155

execute if score #rg_traitor_original switch.data matches 1 run scoreboard players set #rg_traitor_original_y switch.data 100
execute if score #rg_traitor_original switch.data matches 1 run scoreboard players set #rg_traitor_original_mod switch.data 0
execute if score #rg_traitor_original switch.data matches ..1890 summon marker run function switch:maps/survival/traitor_original/regeneration_on_marker

execute if score #rg_traitor_original switch.data matches 1891.. in switch:game run kill @e[type=item,x=2092,y=100,z=2077,distance=..1000]
execute if score #rg_traitor_original switch.data matches 1891.. run data remove storage switch:maps to_regenerate.traitor_original

execute if score #rg_traitor_original switch.data matches 1891.. in minecraft:overworld run forceload remove 2000 2000 2008 2155
execute if score #rg_traitor_original switch.data matches 1891.. in switch:game run forceload remove 2000 2000 2008 2155
execute if score #rg_traitor_original switch.data matches 1891.. in minecraft:overworld run forceload remove 2009 2000 2017 2155
execute if score #rg_traitor_original switch.data matches 1891.. in switch:game run forceload remove 2009 2000 2017 2155
execute if score #rg_traitor_original switch.data matches 1891.. in minecraft:overworld run forceload remove 2018 2000 2025 2155
execute if score #rg_traitor_original switch.data matches 1891.. in switch:game run forceload remove 2018 2000 2025 2155
execute if score #rg_traitor_original switch.data matches 1891.. in minecraft:overworld run forceload remove 2026 2000 2034 2155
execute if score #rg_traitor_original switch.data matches 1891.. in switch:game run forceload remove 2026 2000 2034 2155
execute if score #rg_traitor_original switch.data matches 1891.. in minecraft:overworld run forceload remove 2035 2000 2043 2155
execute if score #rg_traitor_original switch.data matches 1891.. in switch:game run forceload remove 2035 2000 2043 2155
execute if score #rg_traitor_original switch.data matches 1891.. in minecraft:overworld run forceload remove 2044 2000 2052 2155
execute if score #rg_traitor_original switch.data matches 1891.. in switch:game run forceload remove 2044 2000 2052 2155
execute if score #rg_traitor_original switch.data matches 1891.. in minecraft:overworld run forceload remove 2053 2000 2060 2155
execute if score #rg_traitor_original switch.data matches 1891.. in switch:game run forceload remove 2053 2000 2060 2155
execute if score #rg_traitor_original switch.data matches 1891.. in minecraft:overworld run forceload remove 2061 2000 2069 2155
execute if score #rg_traitor_original switch.data matches 1891.. in switch:game run forceload remove 2061 2000 2069 2155
execute if score #rg_traitor_original switch.data matches 1891.. in minecraft:overworld run forceload remove 2070 2000 2078 2155
execute if score #rg_traitor_original switch.data matches 1891.. in switch:game run forceload remove 2070 2000 2078 2155
execute if score #rg_traitor_original switch.data matches 1891.. in minecraft:overworld run forceload remove 2079 2000 2087 2155
execute if score #rg_traitor_original switch.data matches 1891.. in switch:game run forceload remove 2079 2000 2087 2155
execute if score #rg_traitor_original switch.data matches 1891.. in minecraft:overworld run forceload remove 2088 2000 2095 2155
execute if score #rg_traitor_original switch.data matches 1891.. in switch:game run forceload remove 2088 2000 2095 2155
execute if score #rg_traitor_original switch.data matches 1891.. in minecraft:overworld run forceload remove 2096 2000 2104 2155
execute if score #rg_traitor_original switch.data matches 1891.. in switch:game run forceload remove 2096 2000 2104 2155
execute if score #rg_traitor_original switch.data matches 1891.. in minecraft:overworld run forceload remove 2105 2000 2113 2155
execute if score #rg_traitor_original switch.data matches 1891.. in switch:game run forceload remove 2105 2000 2113 2155
execute if score #rg_traitor_original switch.data matches 1891.. in minecraft:overworld run forceload remove 2114 2000 2122 2155
execute if score #rg_traitor_original switch.data matches 1891.. in switch:game run forceload remove 2114 2000 2122 2155
execute if score #rg_traitor_original switch.data matches 1891.. in minecraft:overworld run forceload remove 2123 2000 2130 2155
execute if score #rg_traitor_original switch.data matches 1891.. in switch:game run forceload remove 2123 2000 2130 2155
execute if score #rg_traitor_original switch.data matches 1891.. in minecraft:overworld run forceload remove 2131 2000 2139 2155
execute if score #rg_traitor_original switch.data matches 1891.. in switch:game run forceload remove 2131 2000 2139 2155
execute if score #rg_traitor_original switch.data matches 1891.. in minecraft:overworld run forceload remove 2140 2000 2148 2155
execute if score #rg_traitor_original switch.data matches 1891.. in switch:game run forceload remove 2140 2000 2148 2155
execute if score #rg_traitor_original switch.data matches 1891.. in minecraft:overworld run forceload remove 2149 2000 2157 2155
execute if score #rg_traitor_original switch.data matches 1891.. in switch:game run forceload remove 2149 2000 2157 2155
execute if score #rg_traitor_original switch.data matches 1891.. in minecraft:overworld run forceload remove 2158 2000 2165 2155
execute if score #rg_traitor_original switch.data matches 1891.. in switch:game run forceload remove 2158 2000 2165 2155
execute if score #rg_traitor_original switch.data matches 1891.. in minecraft:overworld run forceload remove 2166 2000 2174 2155
execute if score #rg_traitor_original switch.data matches 1891.. in switch:game run forceload remove 2166 2000 2174 2155
execute if score #rg_traitor_original switch.data matches 1891.. in minecraft:overworld run forceload remove 2175 2000 2184 2155
execute if score #rg_traitor_original switch.data matches 1891.. in switch:game run forceload remove 2175 2000 2184 2155
execute if score #rg_traitor_original switch.data matches 1891.. run function switch:welcome/settle/traitor_original

execute if score #rg_traitor_original switch.data matches 1891.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Traitor Original","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"1","color":"#FFA600"},{"text":"m","color":"#FFE60A"},{"text":"34","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_traitor_original switch.data matches 1891.. run function switch:engine/log_message/apply {message:"Map `Traitor Original` just regenerated!"}

execute if score #rg_traitor_original switch.data matches 1891.. run scoreboard players reset #rg_traitor_original switch.data
execute if score #rg_traitor_original switch.data matches 1.. run schedule function switch:maps/survival/traitor_original/regenerate 1t

