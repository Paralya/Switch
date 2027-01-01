
#> switch:maps/survival/airdox_fish_fight/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/airdox_fish_fight/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_airdox_fish_fight switch.data 1
execute if score #rg_airdox_fish_fight switch.data matches 1 run data modify storage switch:maps to_regenerate.airdox_fish_fight set value 2b
execute if score #rg_airdox_fish_fight switch.data matches 1 in minecraft:overworld run forceload add 0 -12000 7 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1 in switch:game run forceload add 0 -12000 7 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1 in minecraft:overworld run forceload add 8 -12000 16 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1 in switch:game run forceload add 8 -12000 16 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1 in minecraft:overworld run forceload add 17 -12000 24 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1 in switch:game run forceload add 17 -12000 24 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1 in minecraft:overworld run forceload add 25 -12000 33 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1 in switch:game run forceload add 25 -12000 33 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1 in minecraft:overworld run forceload add 34 -12000 41 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1 in switch:game run forceload add 34 -12000 41 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1 in minecraft:overworld run forceload add 42 -12000 50 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1 in switch:game run forceload add 42 -12000 50 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1 in minecraft:overworld run forceload add 51 -12000 58 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1 in switch:game run forceload add 51 -12000 58 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1 in minecraft:overworld run forceload add 59 -12000 67 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1 in switch:game run forceload add 59 -12000 67 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1 in minecraft:overworld run forceload add 68 -12000 75 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1 in switch:game run forceload add 68 -12000 75 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1 in minecraft:overworld run forceload add 76 -12000 83 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1 in switch:game run forceload add 76 -12000 83 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1 in minecraft:overworld run forceload add 84 -12000 92 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1 in switch:game run forceload add 84 -12000 92 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1 in minecraft:overworld run forceload add 93 -12000 100 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1 in switch:game run forceload add 93 -12000 100 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1 in minecraft:overworld run forceload add 101 -12000 109 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1 in switch:game run forceload add 101 -12000 109 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1 in minecraft:overworld run forceload add 110 -12000 117 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1 in switch:game run forceload add 110 -12000 117 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1 in minecraft:overworld run forceload add 118 -12000 126 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1 in switch:game run forceload add 118 -12000 126 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1 in minecraft:overworld run forceload add 127 -12000 134 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1 in switch:game run forceload add 127 -12000 134 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1 in minecraft:overworld run forceload add 135 -12000 143 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1 in switch:game run forceload add 135 -12000 143 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1 in minecraft:overworld run forceload add 144 -12000 152 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1 in switch:game run forceload add 144 -12000 152 -11849

execute if score #rg_airdox_fish_fight switch.data matches 1 run scoreboard players set #rg_airdox_fish_fight_y switch.data 100
execute if score #rg_airdox_fish_fight switch.data matches 1 run scoreboard players set #rg_airdox_fish_fight_mod switch.data 0
execute if score #rg_airdox_fish_fight switch.data matches ..1800 summon marker run function switch:maps/survival/airdox_fish_fight/regeneration_on_marker

execute if score #rg_airdox_fish_fight switch.data matches 1801.. in switch:game run kill @e[type=item,x=76,y=100,z=-11924,distance=..1000]
execute if score #rg_airdox_fish_fight switch.data matches 1801.. run data remove storage switch:maps to_regenerate.airdox_fish_fight

execute if score #rg_airdox_fish_fight switch.data matches 1801.. in minecraft:overworld run forceload remove 0 -12000 7 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1801.. in switch:game run forceload remove 0 -12000 7 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1801.. in minecraft:overworld run forceload remove 8 -12000 16 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1801.. in switch:game run forceload remove 8 -12000 16 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1801.. in minecraft:overworld run forceload remove 17 -12000 24 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1801.. in switch:game run forceload remove 17 -12000 24 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1801.. in minecraft:overworld run forceload remove 25 -12000 33 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1801.. in switch:game run forceload remove 25 -12000 33 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1801.. in minecraft:overworld run forceload remove 34 -12000 41 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1801.. in switch:game run forceload remove 34 -12000 41 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1801.. in minecraft:overworld run forceload remove 42 -12000 50 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1801.. in switch:game run forceload remove 42 -12000 50 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1801.. in minecraft:overworld run forceload remove 51 -12000 58 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1801.. in switch:game run forceload remove 51 -12000 58 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1801.. in minecraft:overworld run forceload remove 59 -12000 67 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1801.. in switch:game run forceload remove 59 -12000 67 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1801.. in minecraft:overworld run forceload remove 68 -12000 75 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1801.. in switch:game run forceload remove 68 -12000 75 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1801.. in minecraft:overworld run forceload remove 76 -12000 83 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1801.. in switch:game run forceload remove 76 -12000 83 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1801.. in minecraft:overworld run forceload remove 84 -12000 92 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1801.. in switch:game run forceload remove 84 -12000 92 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1801.. in minecraft:overworld run forceload remove 93 -12000 100 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1801.. in switch:game run forceload remove 93 -12000 100 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1801.. in minecraft:overworld run forceload remove 101 -12000 109 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1801.. in switch:game run forceload remove 101 -12000 109 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1801.. in minecraft:overworld run forceload remove 110 -12000 117 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1801.. in switch:game run forceload remove 110 -12000 117 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1801.. in minecraft:overworld run forceload remove 118 -12000 126 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1801.. in switch:game run forceload remove 118 -12000 126 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1801.. in minecraft:overworld run forceload remove 127 -12000 134 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1801.. in switch:game run forceload remove 127 -12000 134 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1801.. in minecraft:overworld run forceload remove 135 -12000 143 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1801.. in switch:game run forceload remove 135 -12000 143 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1801.. in minecraft:overworld run forceload remove 144 -12000 152 -11849
execute if score #rg_airdox_fish_fight switch.data matches 1801.. in switch:game run forceload remove 144 -12000 152 -11849

execute if score #rg_airdox_fish_fight switch.data matches 1801.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Dinosaur Volcano","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"1","color":"#FFA600"},{"text":"m","color":"#FFE60A"},{"text":"30","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_airdox_fish_fight switch.data matches 1801.. run function switch:engine/log_message/apply {message:"Map `Dinosaur Volcano` just regenerated!"}

execute if score #rg_airdox_fish_fight switch.data matches 1801.. run scoreboard players reset #rg_airdox_fish_fight switch.data
execute if score #rg_airdox_fish_fight switch.data matches 1.. run schedule function switch:maps/survival/airdox_fish_fight/regenerate 1t

