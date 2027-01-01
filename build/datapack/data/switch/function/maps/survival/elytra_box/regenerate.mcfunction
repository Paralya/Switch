
#> switch:maps/survival/elytra_box/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/elytra_box/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_elytra_box switch.data 1
execute if score #rg_elytra_box switch.data matches 1 run data modify storage switch:maps to_regenerate.elytra_box set value 2b
execute if score #rg_elytra_box switch.data matches 1 in minecraft:overworld run forceload add 2000 -4000 2005 -3841
execute if score #rg_elytra_box switch.data matches 1 in switch:game run forceload add 2000 -4000 2005 -3841
execute if score #rg_elytra_box switch.data matches 1 in minecraft:overworld run forceload add 2006 -4000 2011 -3841
execute if score #rg_elytra_box switch.data matches 1 in switch:game run forceload add 2006 -4000 2011 -3841
execute if score #rg_elytra_box switch.data matches 1 in minecraft:overworld run forceload add 2012 -4000 2018 -3841
execute if score #rg_elytra_box switch.data matches 1 in switch:game run forceload add 2012 -4000 2018 -3841
execute if score #rg_elytra_box switch.data matches 1 in minecraft:overworld run forceload add 2019 -4000 2024 -3841
execute if score #rg_elytra_box switch.data matches 1 in switch:game run forceload add 2019 -4000 2024 -3841
execute if score #rg_elytra_box switch.data matches 1 in minecraft:overworld run forceload add 2025 -4000 2030 -3841
execute if score #rg_elytra_box switch.data matches 1 in switch:game run forceload add 2025 -4000 2030 -3841
execute if score #rg_elytra_box switch.data matches 1 in minecraft:overworld run forceload add 2031 -4000 2036 -3841
execute if score #rg_elytra_box switch.data matches 1 in switch:game run forceload add 2031 -4000 2036 -3841
execute if score #rg_elytra_box switch.data matches 1 in minecraft:overworld run forceload add 2037 -4000 2042 -3841
execute if score #rg_elytra_box switch.data matches 1 in switch:game run forceload add 2037 -4000 2042 -3841
execute if score #rg_elytra_box switch.data matches 1 in minecraft:overworld run forceload add 2043 -4000 2049 -3841
execute if score #rg_elytra_box switch.data matches 1 in switch:game run forceload add 2043 -4000 2049 -3841
execute if score #rg_elytra_box switch.data matches 1 in minecraft:overworld run forceload add 2050 -4000 2055 -3841
execute if score #rg_elytra_box switch.data matches 1 in switch:game run forceload add 2050 -4000 2055 -3841
execute if score #rg_elytra_box switch.data matches 1 in minecraft:overworld run forceload add 2056 -4000 2062 -3841
execute if score #rg_elytra_box switch.data matches 1 in switch:game run forceload add 2056 -4000 2062 -3841

execute if score #rg_elytra_box switch.data matches 1 run scoreboard players set #rg_elytra_box_y switch.data 100
execute if score #rg_elytra_box switch.data matches 1 run scoreboard players set #rg_elytra_box_mod switch.data 0
execute if score #rg_elytra_box switch.data matches ..310 summon marker run function switch:maps/survival/elytra_box/regeneration_on_marker

execute if score #rg_elytra_box switch.data matches 311.. in switch:game run kill @e[type=item,x=2031,y=100,z=-3920,distance=..1000]
execute if score #rg_elytra_box switch.data matches 311.. run data remove storage switch:maps to_regenerate.elytra_box

execute if score #rg_elytra_box switch.data matches 311.. in minecraft:overworld run forceload remove 2000 -4000 2005 -3841
execute if score #rg_elytra_box switch.data matches 311.. in switch:game run forceload remove 2000 -4000 2005 -3841
execute if score #rg_elytra_box switch.data matches 311.. in minecraft:overworld run forceload remove 2006 -4000 2011 -3841
execute if score #rg_elytra_box switch.data matches 311.. in switch:game run forceload remove 2006 -4000 2011 -3841
execute if score #rg_elytra_box switch.data matches 311.. in minecraft:overworld run forceload remove 2012 -4000 2018 -3841
execute if score #rg_elytra_box switch.data matches 311.. in switch:game run forceload remove 2012 -4000 2018 -3841
execute if score #rg_elytra_box switch.data matches 311.. in minecraft:overworld run forceload remove 2019 -4000 2024 -3841
execute if score #rg_elytra_box switch.data matches 311.. in switch:game run forceload remove 2019 -4000 2024 -3841
execute if score #rg_elytra_box switch.data matches 311.. in minecraft:overworld run forceload remove 2025 -4000 2030 -3841
execute if score #rg_elytra_box switch.data matches 311.. in switch:game run forceload remove 2025 -4000 2030 -3841
execute if score #rg_elytra_box switch.data matches 311.. in minecraft:overworld run forceload remove 2031 -4000 2036 -3841
execute if score #rg_elytra_box switch.data matches 311.. in switch:game run forceload remove 2031 -4000 2036 -3841
execute if score #rg_elytra_box switch.data matches 311.. in minecraft:overworld run forceload remove 2037 -4000 2042 -3841
execute if score #rg_elytra_box switch.data matches 311.. in switch:game run forceload remove 2037 -4000 2042 -3841
execute if score #rg_elytra_box switch.data matches 311.. in minecraft:overworld run forceload remove 2043 -4000 2049 -3841
execute if score #rg_elytra_box switch.data matches 311.. in switch:game run forceload remove 2043 -4000 2049 -3841
execute if score #rg_elytra_box switch.data matches 311.. in minecraft:overworld run forceload remove 2050 -4000 2055 -3841
execute if score #rg_elytra_box switch.data matches 311.. in switch:game run forceload remove 2050 -4000 2055 -3841
execute if score #rg_elytra_box switch.data matches 311.. in minecraft:overworld run forceload remove 2056 -4000 2062 -3841
execute if score #rg_elytra_box switch.data matches 311.. in switch:game run forceload remove 2056 -4000 2062 -3841

execute if score #rg_elytra_box switch.data matches 311.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Elytra Box","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"15","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_elytra_box switch.data matches 311.. run function switch:engine/log_message/apply {message:"Map `Elytra Box` just regenerated!"}

execute if score #rg_elytra_box switch.data matches 311.. run scoreboard players reset #rg_elytra_box switch.data
execute if score #rg_elytra_box switch.data matches 1.. run schedule function switch:maps/survival/elytra_box/regenerate 1t

