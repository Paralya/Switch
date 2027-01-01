
#> switch:maps/survival/sheepwars_colored_sheeps/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/sheepwars_colored_sheeps/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_sheepwars_colored_sheeps switch.data 1
execute if score #rg_sheepwars_colored_sheeps switch.data matches 1 run data modify storage switch:maps to_regenerate.sheepwars_colored_sheeps set value 2b
execute if score #rg_sheepwars_colored_sheeps switch.data matches 1 in minecraft:overworld run forceload add -4000 -12000 -3991 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 1 in switch:game run forceload add -4000 -12000 -3991 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 1 in minecraft:overworld run forceload add -3990 -12000 -3982 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 1 in switch:game run forceload add -3990 -12000 -3982 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 1 in minecraft:overworld run forceload add -3981 -12000 -3972 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 1 in switch:game run forceload add -3981 -12000 -3972 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 1 in minecraft:overworld run forceload add -3971 -12000 -3962 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 1 in switch:game run forceload add -3971 -12000 -3962 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 1 in minecraft:overworld run forceload add -3961 -12000 -3952 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 1 in switch:game run forceload add -3961 -12000 -3952 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 1 in minecraft:overworld run forceload add -3951 -12000 -3943 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 1 in switch:game run forceload add -3951 -12000 -3943 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 1 in minecraft:overworld run forceload add -3942 -12000 -3933 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 1 in switch:game run forceload add -3942 -12000 -3933 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 1 in minecraft:overworld run forceload add -3932 -12000 -3923 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 1 in switch:game run forceload add -3932 -12000 -3923 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 1 in minecraft:overworld run forceload add -3922 -12000 -3913 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 1 in switch:game run forceload add -3922 -12000 -3913 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 1 in minecraft:overworld run forceload add -3912 -12000 -3904 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 1 in switch:game run forceload add -3912 -12000 -3904 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 1 in minecraft:overworld run forceload add -3903 -12000 -3893 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 1 in switch:game run forceload add -3903 -12000 -3893 -11894

execute if score #rg_sheepwars_colored_sheeps switch.data matches 1 run scoreboard players set #rg_sheepwars_colored_sheeps_y switch.data 100
execute if score #rg_sheepwars_colored_sheeps switch.data matches 1 run scoreboard players set #rg_sheepwars_colored_sheeps_mod switch.data 0
execute if score #rg_sheepwars_colored_sheeps switch.data matches ..770 summon marker run function switch:maps/survival/sheepwars_colored_sheeps/regeneration_on_marker

execute if score #rg_sheepwars_colored_sheeps switch.data matches 771.. in switch:game run kill @e[type=item,x=-3946,y=100,z=-11947,distance=..1000]
execute if score #rg_sheepwars_colored_sheeps switch.data matches 771.. run data remove storage switch:maps to_regenerate.sheepwars_colored_sheeps

execute if score #rg_sheepwars_colored_sheeps switch.data matches 771.. in minecraft:overworld run forceload remove -4000 -12000 -3991 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 771.. in switch:game run forceload remove -4000 -12000 -3991 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 771.. in minecraft:overworld run forceload remove -3990 -12000 -3982 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 771.. in switch:game run forceload remove -3990 -12000 -3982 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 771.. in minecraft:overworld run forceload remove -3981 -12000 -3972 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 771.. in switch:game run forceload remove -3981 -12000 -3972 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 771.. in minecraft:overworld run forceload remove -3971 -12000 -3962 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 771.. in switch:game run forceload remove -3971 -12000 -3962 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 771.. in minecraft:overworld run forceload remove -3961 -12000 -3952 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 771.. in switch:game run forceload remove -3961 -12000 -3952 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 771.. in minecraft:overworld run forceload remove -3951 -12000 -3943 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 771.. in switch:game run forceload remove -3951 -12000 -3943 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 771.. in minecraft:overworld run forceload remove -3942 -12000 -3933 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 771.. in switch:game run forceload remove -3942 -12000 -3933 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 771.. in minecraft:overworld run forceload remove -3932 -12000 -3923 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 771.. in switch:game run forceload remove -3932 -12000 -3923 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 771.. in minecraft:overworld run forceload remove -3922 -12000 -3913 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 771.. in switch:game run forceload remove -3922 -12000 -3913 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 771.. in minecraft:overworld run forceload remove -3912 -12000 -3904 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 771.. in switch:game run forceload remove -3912 -12000 -3904 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 771.. in minecraft:overworld run forceload remove -3903 -12000 -3893 -11894
execute if score #rg_sheepwars_colored_sheeps switch.data matches 771.. in switch:game run forceload remove -3903 -12000 -3893 -11894

execute if score #rg_sheepwars_colored_sheeps switch.data matches 771.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Colored Sheeps","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"38","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_sheepwars_colored_sheeps switch.data matches 771.. run function switch:engine/log_message/apply {message:"Map `Colored Sheeps` just regenerated!"}

execute if score #rg_sheepwars_colored_sheeps switch.data matches 771.. run scoreboard players reset #rg_sheepwars_colored_sheeps switch.data
execute if score #rg_sheepwars_colored_sheeps switch.data matches 1.. run schedule function switch:maps/survival/sheepwars_colored_sheeps/regenerate 1t

