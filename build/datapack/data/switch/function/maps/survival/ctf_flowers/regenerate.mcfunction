
#> switch:maps/survival/ctf_flowers/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/ctf_flowers/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_ctf_flowers switch.data 1
execute if score #rg_ctf_flowers switch.data matches 1 run data modify storage switch:maps to_regenerate.ctf_flowers set value 2b
execute if score #rg_ctf_flowers switch.data matches 1 in minecraft:overworld run forceload add -12000 -8000 -11989 -7895
execute if score #rg_ctf_flowers switch.data matches 1 in switch:game run forceload add -12000 -8000 -11989 -7895
execute if score #rg_ctf_flowers switch.data matches 1 in minecraft:overworld run forceload add -11988 -8000 -11977 -7895
execute if score #rg_ctf_flowers switch.data matches 1 in switch:game run forceload add -11988 -8000 -11977 -7895
execute if score #rg_ctf_flowers switch.data matches 1 in minecraft:overworld run forceload add -11976 -8000 -11965 -7895
execute if score #rg_ctf_flowers switch.data matches 1 in switch:game run forceload add -11976 -8000 -11965 -7895
execute if score #rg_ctf_flowers switch.data matches 1 in minecraft:overworld run forceload add -11964 -8000 -11953 -7895
execute if score #rg_ctf_flowers switch.data matches 1 in switch:game run forceload add -11964 -8000 -11953 -7895
execute if score #rg_ctf_flowers switch.data matches 1 in minecraft:overworld run forceload add -11952 -8000 -11942 -7895
execute if score #rg_ctf_flowers switch.data matches 1 in switch:game run forceload add -11952 -8000 -11942 -7895
execute if score #rg_ctf_flowers switch.data matches 1 in minecraft:overworld run forceload add -11941 -8000 -11930 -7895
execute if score #rg_ctf_flowers switch.data matches 1 in switch:game run forceload add -11941 -8000 -11930 -7895
execute if score #rg_ctf_flowers switch.data matches 1 in minecraft:overworld run forceload add -11929 -8000 -11918 -7895
execute if score #rg_ctf_flowers switch.data matches 1 in switch:game run forceload add -11929 -8000 -11918 -7895
execute if score #rg_ctf_flowers switch.data matches 1 in minecraft:overworld run forceload add -11917 -8000 -11906 -7895
execute if score #rg_ctf_flowers switch.data matches 1 in switch:game run forceload add -11917 -8000 -11906 -7895
execute if score #rg_ctf_flowers switch.data matches 1 in minecraft:overworld run forceload add -11905 -8000 -11894 -7895
execute if score #rg_ctf_flowers switch.data matches 1 in switch:game run forceload add -11905 -8000 -11894 -7895
execute if score #rg_ctf_flowers switch.data matches 1 in minecraft:overworld run forceload add -11893 -8000 -11882 -7895
execute if score #rg_ctf_flowers switch.data matches 1 in switch:game run forceload add -11893 -8000 -11882 -7895
execute if score #rg_ctf_flowers switch.data matches 1 in minecraft:overworld run forceload add -11881 -8000 -11870 -7895
execute if score #rg_ctf_flowers switch.data matches 1 in switch:game run forceload add -11881 -8000 -11870 -7895
execute if score #rg_ctf_flowers switch.data matches 1 in minecraft:overworld run forceload add -11869 -8000 -11858 -7895
execute if score #rg_ctf_flowers switch.data matches 1 in switch:game run forceload add -11869 -8000 -11858 -7895
execute if score #rg_ctf_flowers switch.data matches 1 in minecraft:overworld run forceload add -11857 -8000 -11847 -7895
execute if score #rg_ctf_flowers switch.data matches 1 in switch:game run forceload add -11857 -8000 -11847 -7895
execute if score #rg_ctf_flowers switch.data matches 1 in minecraft:overworld run forceload add -11846 -8000 -11835 -7895
execute if score #rg_ctf_flowers switch.data matches 1 in switch:game run forceload add -11846 -8000 -11835 -7895
execute if score #rg_ctf_flowers switch.data matches 1 in minecraft:overworld run forceload add -11834 -8000 -11823 -7895
execute if score #rg_ctf_flowers switch.data matches 1 in switch:game run forceload add -11834 -8000 -11823 -7895
execute if score #rg_ctf_flowers switch.data matches 1 in minecraft:overworld run forceload add -11822 -8000 -11811 -7895
execute if score #rg_ctf_flowers switch.data matches 1 in switch:game run forceload add -11822 -8000 -11811 -7895
execute if score #rg_ctf_flowers switch.data matches 1 in minecraft:overworld run forceload add -11810 -8000 -11798 -7895
execute if score #rg_ctf_flowers switch.data matches 1 in switch:game run forceload add -11810 -8000 -11798 -7895

execute if score #rg_ctf_flowers switch.data matches 1 run scoreboard players set #rg_ctf_flowers_y switch.data 100
execute if score #rg_ctf_flowers switch.data matches 1 run scoreboard players set #rg_ctf_flowers_mod switch.data 0
execute if score #rg_ctf_flowers switch.data matches ..1700 summon marker run function switch:maps/survival/ctf_flowers/regeneration_on_marker

execute if score #rg_ctf_flowers switch.data matches 1701.. in switch:game run kill @e[type=item,x=-11899,y=100,z=-7947,distance=..1000]
execute if score #rg_ctf_flowers switch.data matches 1701.. run data remove storage switch:maps to_regenerate.ctf_flowers

execute if score #rg_ctf_flowers switch.data matches 1701.. in minecraft:overworld run forceload remove -12000 -8000 -11989 -7895
execute if score #rg_ctf_flowers switch.data matches 1701.. in switch:game run forceload remove -12000 -8000 -11989 -7895
execute if score #rg_ctf_flowers switch.data matches 1701.. in minecraft:overworld run forceload remove -11988 -8000 -11977 -7895
execute if score #rg_ctf_flowers switch.data matches 1701.. in switch:game run forceload remove -11988 -8000 -11977 -7895
execute if score #rg_ctf_flowers switch.data matches 1701.. in minecraft:overworld run forceload remove -11976 -8000 -11965 -7895
execute if score #rg_ctf_flowers switch.data matches 1701.. in switch:game run forceload remove -11976 -8000 -11965 -7895
execute if score #rg_ctf_flowers switch.data matches 1701.. in minecraft:overworld run forceload remove -11964 -8000 -11953 -7895
execute if score #rg_ctf_flowers switch.data matches 1701.. in switch:game run forceload remove -11964 -8000 -11953 -7895
execute if score #rg_ctf_flowers switch.data matches 1701.. in minecraft:overworld run forceload remove -11952 -8000 -11942 -7895
execute if score #rg_ctf_flowers switch.data matches 1701.. in switch:game run forceload remove -11952 -8000 -11942 -7895
execute if score #rg_ctf_flowers switch.data matches 1701.. in minecraft:overworld run forceload remove -11941 -8000 -11930 -7895
execute if score #rg_ctf_flowers switch.data matches 1701.. in switch:game run forceload remove -11941 -8000 -11930 -7895
execute if score #rg_ctf_flowers switch.data matches 1701.. in minecraft:overworld run forceload remove -11929 -8000 -11918 -7895
execute if score #rg_ctf_flowers switch.data matches 1701.. in switch:game run forceload remove -11929 -8000 -11918 -7895
execute if score #rg_ctf_flowers switch.data matches 1701.. in minecraft:overworld run forceload remove -11917 -8000 -11906 -7895
execute if score #rg_ctf_flowers switch.data matches 1701.. in switch:game run forceload remove -11917 -8000 -11906 -7895
execute if score #rg_ctf_flowers switch.data matches 1701.. in minecraft:overworld run forceload remove -11905 -8000 -11894 -7895
execute if score #rg_ctf_flowers switch.data matches 1701.. in switch:game run forceload remove -11905 -8000 -11894 -7895
execute if score #rg_ctf_flowers switch.data matches 1701.. in minecraft:overworld run forceload remove -11893 -8000 -11882 -7895
execute if score #rg_ctf_flowers switch.data matches 1701.. in switch:game run forceload remove -11893 -8000 -11882 -7895
execute if score #rg_ctf_flowers switch.data matches 1701.. in minecraft:overworld run forceload remove -11881 -8000 -11870 -7895
execute if score #rg_ctf_flowers switch.data matches 1701.. in switch:game run forceload remove -11881 -8000 -11870 -7895
execute if score #rg_ctf_flowers switch.data matches 1701.. in minecraft:overworld run forceload remove -11869 -8000 -11858 -7895
execute if score #rg_ctf_flowers switch.data matches 1701.. in switch:game run forceload remove -11869 -8000 -11858 -7895
execute if score #rg_ctf_flowers switch.data matches 1701.. in minecraft:overworld run forceload remove -11857 -8000 -11847 -7895
execute if score #rg_ctf_flowers switch.data matches 1701.. in switch:game run forceload remove -11857 -8000 -11847 -7895
execute if score #rg_ctf_flowers switch.data matches 1701.. in minecraft:overworld run forceload remove -11846 -8000 -11835 -7895
execute if score #rg_ctf_flowers switch.data matches 1701.. in switch:game run forceload remove -11846 -8000 -11835 -7895
execute if score #rg_ctf_flowers switch.data matches 1701.. in minecraft:overworld run forceload remove -11834 -8000 -11823 -7895
execute if score #rg_ctf_flowers switch.data matches 1701.. in switch:game run forceload remove -11834 -8000 -11823 -7895
execute if score #rg_ctf_flowers switch.data matches 1701.. in minecraft:overworld run forceload remove -11822 -8000 -11811 -7895
execute if score #rg_ctf_flowers switch.data matches 1701.. in switch:game run forceload remove -11822 -8000 -11811 -7895
execute if score #rg_ctf_flowers switch.data matches 1701.. in minecraft:overworld run forceload remove -11810 -8000 -11798 -7895
execute if score #rg_ctf_flowers switch.data matches 1701.. in switch:game run forceload remove -11810 -8000 -11798 -7895

execute if score #rg_ctf_flowers switch.data matches 1701.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Fairy Garden","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"1","color":"#FFA600"},{"text":"m","color":"#FFE60A"},{"text":"25","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_ctf_flowers switch.data matches 1701.. run function switch:engine/log_message/apply {message:"Map `Fairy Garden` just regenerated!"}

execute if score #rg_ctf_flowers switch.data matches 1701.. run scoreboard players reset #rg_ctf_flowers switch.data
execute if score #rg_ctf_flowers switch.data matches 1.. run schedule function switch:maps/survival/ctf_flowers/regenerate 1t

