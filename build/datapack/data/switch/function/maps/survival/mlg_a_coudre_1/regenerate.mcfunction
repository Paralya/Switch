
#> switch:maps/survival/mlg_a_coudre_1/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/mlg_a_coudre_1/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_mlg_a_coudre_1 switch.data 1
execute if score #rg_mlg_a_coudre_1 switch.data matches 1 run data modify storage switch:maps to_regenerate.mlg_a_coudre_1 set value 2b
execute if score #rg_mlg_a_coudre_1 switch.data matches 1 in minecraft:overworld run forceload add 6000 -2000 6008 -1910
execute if score #rg_mlg_a_coudre_1 switch.data matches 1 in switch:game run forceload add 6000 -2000 6008 -1910
execute if score #rg_mlg_a_coudre_1 switch.data matches 1 in minecraft:overworld run forceload add 6009 -2000 6018 -1910
execute if score #rg_mlg_a_coudre_1 switch.data matches 1 in switch:game run forceload add 6009 -2000 6018 -1910
execute if score #rg_mlg_a_coudre_1 switch.data matches 1 in minecraft:overworld run forceload add 6019 -2000 6027 -1910
execute if score #rg_mlg_a_coudre_1 switch.data matches 1 in switch:game run forceload add 6019 -2000 6027 -1910
execute if score #rg_mlg_a_coudre_1 switch.data matches 1 in minecraft:overworld run forceload add 6028 -2000 6037 -1910
execute if score #rg_mlg_a_coudre_1 switch.data matches 1 in switch:game run forceload add 6028 -2000 6037 -1910
execute if score #rg_mlg_a_coudre_1 switch.data matches 1 in minecraft:overworld run forceload add 6038 -2000 6046 -1910
execute if score #rg_mlg_a_coudre_1 switch.data matches 1 in switch:game run forceload add 6038 -2000 6046 -1910
execute if score #rg_mlg_a_coudre_1 switch.data matches 1 in minecraft:overworld run forceload add 6047 -2000 6055 -1910
execute if score #rg_mlg_a_coudre_1 switch.data matches 1 in switch:game run forceload add 6047 -2000 6055 -1910
execute if score #rg_mlg_a_coudre_1 switch.data matches 1 in minecraft:overworld run forceload add 6056 -2000 6065 -1910
execute if score #rg_mlg_a_coudre_1 switch.data matches 1 in switch:game run forceload add 6056 -2000 6065 -1910
execute if score #rg_mlg_a_coudre_1 switch.data matches 1 in minecraft:overworld run forceload add 6066 -2000 6075 -1910
execute if score #rg_mlg_a_coudre_1 switch.data matches 1 in switch:game run forceload add 6066 -2000 6075 -1910

execute if score #rg_mlg_a_coudre_1 switch.data matches 1 run scoreboard players set #rg_mlg_a_coudre_1_y switch.data 100
execute if score #rg_mlg_a_coudre_1 switch.data matches 1 run scoreboard players set #rg_mlg_a_coudre_1_mod switch.data 0
execute if score #rg_mlg_a_coudre_1 switch.data matches ..1040 summon marker run function switch:maps/survival/mlg_a_coudre_1/regeneration_on_marker

execute if score #rg_mlg_a_coudre_1 switch.data matches 1041.. in switch:game run kill @e[type=item,x=6037,y=100,z=-1955,distance=..1000]
execute if score #rg_mlg_a_coudre_1 switch.data matches 1041.. run data remove storage switch:maps to_regenerate.mlg_a_coudre_1

execute if score #rg_mlg_a_coudre_1 switch.data matches 1041.. in minecraft:overworld run forceload remove 6000 -2000 6008 -1910
execute if score #rg_mlg_a_coudre_1 switch.data matches 1041.. in switch:game run forceload remove 6000 -2000 6008 -1910
execute if score #rg_mlg_a_coudre_1 switch.data matches 1041.. in minecraft:overworld run forceload remove 6009 -2000 6018 -1910
execute if score #rg_mlg_a_coudre_1 switch.data matches 1041.. in switch:game run forceload remove 6009 -2000 6018 -1910
execute if score #rg_mlg_a_coudre_1 switch.data matches 1041.. in minecraft:overworld run forceload remove 6019 -2000 6027 -1910
execute if score #rg_mlg_a_coudre_1 switch.data matches 1041.. in switch:game run forceload remove 6019 -2000 6027 -1910
execute if score #rg_mlg_a_coudre_1 switch.data matches 1041.. in minecraft:overworld run forceload remove 6028 -2000 6037 -1910
execute if score #rg_mlg_a_coudre_1 switch.data matches 1041.. in switch:game run forceload remove 6028 -2000 6037 -1910
execute if score #rg_mlg_a_coudre_1 switch.data matches 1041.. in minecraft:overworld run forceload remove 6038 -2000 6046 -1910
execute if score #rg_mlg_a_coudre_1 switch.data matches 1041.. in switch:game run forceload remove 6038 -2000 6046 -1910
execute if score #rg_mlg_a_coudre_1 switch.data matches 1041.. in minecraft:overworld run forceload remove 6047 -2000 6055 -1910
execute if score #rg_mlg_a_coudre_1 switch.data matches 1041.. in switch:game run forceload remove 6047 -2000 6055 -1910
execute if score #rg_mlg_a_coudre_1 switch.data matches 1041.. in minecraft:overworld run forceload remove 6056 -2000 6065 -1910
execute if score #rg_mlg_a_coudre_1 switch.data matches 1041.. in switch:game run forceload remove 6056 -2000 6065 -1910
execute if score #rg_mlg_a_coudre_1 switch.data matches 1041.. in minecraft:overworld run forceload remove 6066 -2000 6075 -1910
execute if score #rg_mlg_a_coudre_1 switch.data matches 1041.. in switch:game run forceload remove 6066 -2000 6075 -1910

execute if score #rg_mlg_a_coudre_1 switch.data matches 1041.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"MLG à coudre 1","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"52","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_mlg_a_coudre_1 switch.data matches 1041.. run function switch:engine/log_message/apply {message:"Map `MLG à coudre 1` just regenerated!"}

execute if score #rg_mlg_a_coudre_1 switch.data matches 1041.. run scoreboard players reset #rg_mlg_a_coudre_1 switch.data
execute if score #rg_mlg_a_coudre_1 switch.data matches 1.. run schedule function switch:maps/survival/mlg_a_coudre_1/regenerate 1t

