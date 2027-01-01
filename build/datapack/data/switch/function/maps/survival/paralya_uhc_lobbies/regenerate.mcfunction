
#> switch:maps/survival/paralya_uhc_lobbies/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/paralya_uhc_lobbies/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_paralya_uhc_lobbies switch.data 1
execute if score #rg_paralya_uhc_lobbies switch.data matches 1 run data modify storage switch:maps to_regenerate.paralya_uhc_lobbies set value 2b
execute if score #rg_paralya_uhc_lobbies switch.data matches 1 in minecraft:overworld run forceload add -10000 -4000 -9991 -3910
execute if score #rg_paralya_uhc_lobbies switch.data matches 1 in switch:game run forceload add -10000 -4000 -9991 -3910
execute if score #rg_paralya_uhc_lobbies switch.data matches 1 in minecraft:overworld run forceload add -9990 -4000 -9981 -3910
execute if score #rg_paralya_uhc_lobbies switch.data matches 1 in switch:game run forceload add -9990 -4000 -9981 -3910
execute if score #rg_paralya_uhc_lobbies switch.data matches 1 in minecraft:overworld run forceload add -9980 -4000 -9971 -3910
execute if score #rg_paralya_uhc_lobbies switch.data matches 1 in switch:game run forceload add -9980 -4000 -9971 -3910
execute if score #rg_paralya_uhc_lobbies switch.data matches 1 in minecraft:overworld run forceload add -9970 -4000 -9961 -3910
execute if score #rg_paralya_uhc_lobbies switch.data matches 1 in switch:game run forceload add -9970 -4000 -9961 -3910
execute if score #rg_paralya_uhc_lobbies switch.data matches 1 in minecraft:overworld run forceload add -9960 -4000 -9951 -3910
execute if score #rg_paralya_uhc_lobbies switch.data matches 1 in switch:game run forceload add -9960 -4000 -9951 -3910
execute if score #rg_paralya_uhc_lobbies switch.data matches 1 in minecraft:overworld run forceload add -9950 -4000 -9941 -3910
execute if score #rg_paralya_uhc_lobbies switch.data matches 1 in switch:game run forceload add -9950 -4000 -9941 -3910
execute if score #rg_paralya_uhc_lobbies switch.data matches 1 in minecraft:overworld run forceload add -9940 -4000 -9931 -3910
execute if score #rg_paralya_uhc_lobbies switch.data matches 1 in switch:game run forceload add -9940 -4000 -9931 -3910
execute if score #rg_paralya_uhc_lobbies switch.data matches 1 in minecraft:overworld run forceload add -9930 -4000 -9921 -3910
execute if score #rg_paralya_uhc_lobbies switch.data matches 1 in switch:game run forceload add -9930 -4000 -9921 -3910
execute if score #rg_paralya_uhc_lobbies switch.data matches 1 in minecraft:overworld run forceload add -9920 -4000 -9910 -3910
execute if score #rg_paralya_uhc_lobbies switch.data matches 1 in switch:game run forceload add -9920 -4000 -9910 -3910

execute if score #rg_paralya_uhc_lobbies switch.data matches 1 run scoreboard players set #rg_paralya_uhc_lobbies_y switch.data 100
execute if score #rg_paralya_uhc_lobbies switch.data matches 1 run scoreboard players set #rg_paralya_uhc_lobbies_mod switch.data 0
execute if score #rg_paralya_uhc_lobbies switch.data matches ..846 summon marker run function switch:maps/survival/paralya_uhc_lobbies/regeneration_on_marker

execute if score #rg_paralya_uhc_lobbies switch.data matches 847.. in switch:game run kill @e[type=item,x=-9955,y=100,z=-3955,distance=..1000]
execute if score #rg_paralya_uhc_lobbies switch.data matches 847.. run data remove storage switch:maps to_regenerate.paralya_uhc_lobbies

execute if score #rg_paralya_uhc_lobbies switch.data matches 847.. in minecraft:overworld run forceload remove -10000 -4000 -9991 -3910
execute if score #rg_paralya_uhc_lobbies switch.data matches 847.. in switch:game run forceload remove -10000 -4000 -9991 -3910
execute if score #rg_paralya_uhc_lobbies switch.data matches 847.. in minecraft:overworld run forceload remove -9990 -4000 -9981 -3910
execute if score #rg_paralya_uhc_lobbies switch.data matches 847.. in switch:game run forceload remove -9990 -4000 -9981 -3910
execute if score #rg_paralya_uhc_lobbies switch.data matches 847.. in minecraft:overworld run forceload remove -9980 -4000 -9971 -3910
execute if score #rg_paralya_uhc_lobbies switch.data matches 847.. in switch:game run forceload remove -9980 -4000 -9971 -3910
execute if score #rg_paralya_uhc_lobbies switch.data matches 847.. in minecraft:overworld run forceload remove -9970 -4000 -9961 -3910
execute if score #rg_paralya_uhc_lobbies switch.data matches 847.. in switch:game run forceload remove -9970 -4000 -9961 -3910
execute if score #rg_paralya_uhc_lobbies switch.data matches 847.. in minecraft:overworld run forceload remove -9960 -4000 -9951 -3910
execute if score #rg_paralya_uhc_lobbies switch.data matches 847.. in switch:game run forceload remove -9960 -4000 -9951 -3910
execute if score #rg_paralya_uhc_lobbies switch.data matches 847.. in minecraft:overworld run forceload remove -9950 -4000 -9941 -3910
execute if score #rg_paralya_uhc_lobbies switch.data matches 847.. in switch:game run forceload remove -9950 -4000 -9941 -3910
execute if score #rg_paralya_uhc_lobbies switch.data matches 847.. in minecraft:overworld run forceload remove -9940 -4000 -9931 -3910
execute if score #rg_paralya_uhc_lobbies switch.data matches 847.. in switch:game run forceload remove -9940 -4000 -9931 -3910
execute if score #rg_paralya_uhc_lobbies switch.data matches 847.. in minecraft:overworld run forceload remove -9930 -4000 -9921 -3910
execute if score #rg_paralya_uhc_lobbies switch.data matches 847.. in switch:game run forceload remove -9930 -4000 -9921 -3910
execute if score #rg_paralya_uhc_lobbies switch.data matches 847.. in minecraft:overworld run forceload remove -9920 -4000 -9910 -3910
execute if score #rg_paralya_uhc_lobbies switch.data matches 847.. in switch:game run forceload remove -9920 -4000 -9910 -3910

execute if score #rg_paralya_uhc_lobbies switch.data matches 847.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Paralya UHC Lobbies","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"42","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_paralya_uhc_lobbies switch.data matches 847.. run function switch:engine/log_message/apply {message:"Map `Paralya UHC Lobbies` just regenerated!"}

execute if score #rg_paralya_uhc_lobbies switch.data matches 847.. run scoreboard players reset #rg_paralya_uhc_lobbies switch.data
execute if score #rg_paralya_uhc_lobbies switch.data matches 1.. run schedule function switch:maps/survival/paralya_uhc_lobbies/regenerate 1t

