
#> switch:maps/survival/lost_graveyard_remastered/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/lost_graveyard_remastered/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_lost_graveyard_remastered switch.data 1
execute if score #rg_lost_graveyard_remastered switch.data matches 1 run data modify storage switch:maps to_regenerate.lost_graveyard_remastered set value 2b
execute if score #rg_lost_graveyard_remastered switch.data matches 1 in minecraft:overworld run forceload add 2000 10000 2008 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1 in switch:game run forceload add 2000 10000 2008 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1 in minecraft:overworld run forceload add 2009 10000 2018 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1 in switch:game run forceload add 2009 10000 2018 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1 in minecraft:overworld run forceload add 2019 10000 2027 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1 in switch:game run forceload add 2019 10000 2027 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1 in minecraft:overworld run forceload add 2028 10000 2037 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1 in switch:game run forceload add 2028 10000 2037 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1 in minecraft:overworld run forceload add 2038 10000 2046 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1 in switch:game run forceload add 2038 10000 2046 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1 in minecraft:overworld run forceload add 2047 10000 2055 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1 in switch:game run forceload add 2047 10000 2055 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1 in minecraft:overworld run forceload add 2056 10000 2065 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1 in switch:game run forceload add 2056 10000 2065 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1 in minecraft:overworld run forceload add 2066 10000 2074 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1 in switch:game run forceload add 2066 10000 2074 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1 in minecraft:overworld run forceload add 2075 10000 2083 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1 in switch:game run forceload add 2075 10000 2083 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1 in minecraft:overworld run forceload add 2084 10000 2093 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1 in switch:game run forceload add 2084 10000 2093 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1 in minecraft:overworld run forceload add 2094 10000 2102 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1 in switch:game run forceload add 2094 10000 2102 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1 in minecraft:overworld run forceload add 2103 10000 2111 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1 in switch:game run forceload add 2103 10000 2111 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1 in minecraft:overworld run forceload add 2112 10000 2121 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1 in switch:game run forceload add 2112 10000 2121 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1 in minecraft:overworld run forceload add 2122 10000 2130 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1 in switch:game run forceload add 2122 10000 2130 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1 in minecraft:overworld run forceload add 2131 10000 2140 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1 in switch:game run forceload add 2131 10000 2140 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1 in minecraft:overworld run forceload add 2141 10000 2150 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1 in switch:game run forceload add 2141 10000 2150 10134

execute if score #rg_lost_graveyard_remastered switch.data matches 1 run scoreboard players set #rg_lost_graveyard_remastered_y switch.data 100
execute if score #rg_lost_graveyard_remastered switch.data matches 1 run scoreboard players set #rg_lost_graveyard_remastered_mod switch.data 0
execute if score #rg_lost_graveyard_remastered switch.data matches ..1008 summon marker run function switch:maps/survival/lost_graveyard_remastered/regeneration_on_marker

execute if score #rg_lost_graveyard_remastered switch.data matches 1009.. in switch:game run kill @e[type=item,x=2075,y=100,z=10067,distance=..1000]
execute if score #rg_lost_graveyard_remastered switch.data matches 1009.. run data remove storage switch:maps to_regenerate.lost_graveyard_remastered

execute if score #rg_lost_graveyard_remastered switch.data matches 1009.. in minecraft:overworld run forceload remove 2000 10000 2008 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1009.. in switch:game run forceload remove 2000 10000 2008 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1009.. in minecraft:overworld run forceload remove 2009 10000 2018 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1009.. in switch:game run forceload remove 2009 10000 2018 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1009.. in minecraft:overworld run forceload remove 2019 10000 2027 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1009.. in switch:game run forceload remove 2019 10000 2027 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1009.. in minecraft:overworld run forceload remove 2028 10000 2037 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1009.. in switch:game run forceload remove 2028 10000 2037 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1009.. in minecraft:overworld run forceload remove 2038 10000 2046 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1009.. in switch:game run forceload remove 2038 10000 2046 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1009.. in minecraft:overworld run forceload remove 2047 10000 2055 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1009.. in switch:game run forceload remove 2047 10000 2055 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1009.. in minecraft:overworld run forceload remove 2056 10000 2065 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1009.. in switch:game run forceload remove 2056 10000 2065 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1009.. in minecraft:overworld run forceload remove 2066 10000 2074 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1009.. in switch:game run forceload remove 2066 10000 2074 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1009.. in minecraft:overworld run forceload remove 2075 10000 2083 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1009.. in switch:game run forceload remove 2075 10000 2083 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1009.. in minecraft:overworld run forceload remove 2084 10000 2093 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1009.. in switch:game run forceload remove 2084 10000 2093 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1009.. in minecraft:overworld run forceload remove 2094 10000 2102 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1009.. in switch:game run forceload remove 2094 10000 2102 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1009.. in minecraft:overworld run forceload remove 2103 10000 2111 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1009.. in switch:game run forceload remove 2103 10000 2111 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1009.. in minecraft:overworld run forceload remove 2112 10000 2121 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1009.. in switch:game run forceload remove 2112 10000 2121 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1009.. in minecraft:overworld run forceload remove 2122 10000 2130 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1009.. in switch:game run forceload remove 2122 10000 2130 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1009.. in minecraft:overworld run forceload remove 2131 10000 2140 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1009.. in switch:game run forceload remove 2131 10000 2140 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1009.. in minecraft:overworld run forceload remove 2141 10000 2150 10134
execute if score #rg_lost_graveyard_remastered switch.data matches 1009.. in switch:game run forceload remove 2141 10000 2150 10134

execute if score #rg_lost_graveyard_remastered switch.data matches 1009.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Lost Graveyard Remastered","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"50","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_lost_graveyard_remastered switch.data matches 1009.. run function switch:engine/log_message/apply {message:"Map `Lost Graveyard Remastered` just regenerated!"}

execute if score #rg_lost_graveyard_remastered switch.data matches 1009.. run scoreboard players reset #rg_lost_graveyard_remastered switch.data
execute if score #rg_lost_graveyard_remastered switch.data matches 1.. run schedule function switch:maps/survival/lost_graveyard_remastered/regenerate 1t

