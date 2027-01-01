
#> switch:maps/survival/jn_murder_mystery/regenerate
#
# @within	switch:modes/_common/finish_regeneration
#			switch:maps/survival/jn_murder_mystery/regenerate 1t [ scheduled ]
#			switch:maps/loop_regenerate_every_maps
#			switch:maps/regenerate_map
#			switch:maps/resume_regeneration
#

scoreboard players add #rg_jn_murder_mystery switch.data 1
execute if score #rg_jn_murder_mystery switch.data matches 1 run data modify storage switch:maps to_regenerate.jn_murder_mystery set value 2b
execute if score #rg_jn_murder_mystery switch.data matches 1 in minecraft:overworld run forceload add -4000 10000 -3991 10123
execute if score #rg_jn_murder_mystery switch.data matches 1 in switch:game run forceload add -4000 10000 -3991 10123
execute if score #rg_jn_murder_mystery switch.data matches 1 in minecraft:overworld run forceload add -3990 10000 -3981 10123
execute if score #rg_jn_murder_mystery switch.data matches 1 in switch:game run forceload add -3990 10000 -3981 10123
execute if score #rg_jn_murder_mystery switch.data matches 1 in minecraft:overworld run forceload add -3980 10000 -3971 10123
execute if score #rg_jn_murder_mystery switch.data matches 1 in switch:game run forceload add -3980 10000 -3971 10123
execute if score #rg_jn_murder_mystery switch.data matches 1 in minecraft:overworld run forceload add -3970 10000 -3961 10123
execute if score #rg_jn_murder_mystery switch.data matches 1 in switch:game run forceload add -3970 10000 -3961 10123
execute if score #rg_jn_murder_mystery switch.data matches 1 in minecraft:overworld run forceload add -3960 10000 -3951 10123
execute if score #rg_jn_murder_mystery switch.data matches 1 in switch:game run forceload add -3960 10000 -3951 10123
execute if score #rg_jn_murder_mystery switch.data matches 1 in minecraft:overworld run forceload add -3950 10000 -3941 10123
execute if score #rg_jn_murder_mystery switch.data matches 1 in switch:game run forceload add -3950 10000 -3941 10123
execute if score #rg_jn_murder_mystery switch.data matches 1 in minecraft:overworld run forceload add -3940 10000 -3931 10123
execute if score #rg_jn_murder_mystery switch.data matches 1 in switch:game run forceload add -3940 10000 -3931 10123
execute if score #rg_jn_murder_mystery switch.data matches 1 in minecraft:overworld run forceload add -3930 10000 -3922 10123
execute if score #rg_jn_murder_mystery switch.data matches 1 in switch:game run forceload add -3930 10000 -3922 10123
execute if score #rg_jn_murder_mystery switch.data matches 1 in minecraft:overworld run forceload add -3921 10000 -3912 10123
execute if score #rg_jn_murder_mystery switch.data matches 1 in switch:game run forceload add -3921 10000 -3912 10123
execute if score #rg_jn_murder_mystery switch.data matches 1 in minecraft:overworld run forceload add -3911 10000 -3902 10123
execute if score #rg_jn_murder_mystery switch.data matches 1 in switch:game run forceload add -3911 10000 -3902 10123
execute if score #rg_jn_murder_mystery switch.data matches 1 in minecraft:overworld run forceload add -3901 10000 -3892 10123
execute if score #rg_jn_murder_mystery switch.data matches 1 in switch:game run forceload add -3901 10000 -3892 10123
execute if score #rg_jn_murder_mystery switch.data matches 1 in minecraft:overworld run forceload add -3891 10000 -3882 10123
execute if score #rg_jn_murder_mystery switch.data matches 1 in switch:game run forceload add -3891 10000 -3882 10123
execute if score #rg_jn_murder_mystery switch.data matches 1 in minecraft:overworld run forceload add -3881 10000 -3872 10123
execute if score #rg_jn_murder_mystery switch.data matches 1 in switch:game run forceload add -3881 10000 -3872 10123
execute if score #rg_jn_murder_mystery switch.data matches 1 in minecraft:overworld run forceload add -3871 10000 -3862 10123
execute if score #rg_jn_murder_mystery switch.data matches 1 in switch:game run forceload add -3871 10000 -3862 10123
execute if score #rg_jn_murder_mystery switch.data matches 1 in minecraft:overworld run forceload add -3861 10000 -3851 10123
execute if score #rg_jn_murder_mystery switch.data matches 1 in switch:game run forceload add -3861 10000 -3851 10123

execute if score #rg_jn_murder_mystery switch.data matches 1 run scoreboard players set #rg_jn_murder_mystery_y switch.data 100
execute if score #rg_jn_murder_mystery switch.data matches 1 run scoreboard players set #rg_jn_murder_mystery_mod switch.data 0
execute if score #rg_jn_murder_mystery switch.data matches ..945 summon marker run function switch:maps/survival/jn_murder_mystery/regeneration_on_marker

execute if score #rg_jn_murder_mystery switch.data matches 946.. in switch:game run kill @e[type=item,x=-3925,y=100,z=10061,distance=..1000]
execute if score #rg_jn_murder_mystery switch.data matches 946.. run data remove storage switch:maps to_regenerate.jn_murder_mystery

execute if score #rg_jn_murder_mystery switch.data matches 946.. in minecraft:overworld run forceload remove -4000 10000 -3991 10123
execute if score #rg_jn_murder_mystery switch.data matches 946.. in switch:game run forceload remove -4000 10000 -3991 10123
execute if score #rg_jn_murder_mystery switch.data matches 946.. in minecraft:overworld run forceload remove -3990 10000 -3981 10123
execute if score #rg_jn_murder_mystery switch.data matches 946.. in switch:game run forceload remove -3990 10000 -3981 10123
execute if score #rg_jn_murder_mystery switch.data matches 946.. in minecraft:overworld run forceload remove -3980 10000 -3971 10123
execute if score #rg_jn_murder_mystery switch.data matches 946.. in switch:game run forceload remove -3980 10000 -3971 10123
execute if score #rg_jn_murder_mystery switch.data matches 946.. in minecraft:overworld run forceload remove -3970 10000 -3961 10123
execute if score #rg_jn_murder_mystery switch.data matches 946.. in switch:game run forceload remove -3970 10000 -3961 10123
execute if score #rg_jn_murder_mystery switch.data matches 946.. in minecraft:overworld run forceload remove -3960 10000 -3951 10123
execute if score #rg_jn_murder_mystery switch.data matches 946.. in switch:game run forceload remove -3960 10000 -3951 10123
execute if score #rg_jn_murder_mystery switch.data matches 946.. in minecraft:overworld run forceload remove -3950 10000 -3941 10123
execute if score #rg_jn_murder_mystery switch.data matches 946.. in switch:game run forceload remove -3950 10000 -3941 10123
execute if score #rg_jn_murder_mystery switch.data matches 946.. in minecraft:overworld run forceload remove -3940 10000 -3931 10123
execute if score #rg_jn_murder_mystery switch.data matches 946.. in switch:game run forceload remove -3940 10000 -3931 10123
execute if score #rg_jn_murder_mystery switch.data matches 946.. in minecraft:overworld run forceload remove -3930 10000 -3922 10123
execute if score #rg_jn_murder_mystery switch.data matches 946.. in switch:game run forceload remove -3930 10000 -3922 10123
execute if score #rg_jn_murder_mystery switch.data matches 946.. in minecraft:overworld run forceload remove -3921 10000 -3912 10123
execute if score #rg_jn_murder_mystery switch.data matches 946.. in switch:game run forceload remove -3921 10000 -3912 10123
execute if score #rg_jn_murder_mystery switch.data matches 946.. in minecraft:overworld run forceload remove -3911 10000 -3902 10123
execute if score #rg_jn_murder_mystery switch.data matches 946.. in switch:game run forceload remove -3911 10000 -3902 10123
execute if score #rg_jn_murder_mystery switch.data matches 946.. in minecraft:overworld run forceload remove -3901 10000 -3892 10123
execute if score #rg_jn_murder_mystery switch.data matches 946.. in switch:game run forceload remove -3901 10000 -3892 10123
execute if score #rg_jn_murder_mystery switch.data matches 946.. in minecraft:overworld run forceload remove -3891 10000 -3882 10123
execute if score #rg_jn_murder_mystery switch.data matches 946.. in switch:game run forceload remove -3891 10000 -3882 10123
execute if score #rg_jn_murder_mystery switch.data matches 946.. in minecraft:overworld run forceload remove -3881 10000 -3872 10123
execute if score #rg_jn_murder_mystery switch.data matches 946.. in switch:game run forceload remove -3881 10000 -3872 10123
execute if score #rg_jn_murder_mystery switch.data matches 946.. in minecraft:overworld run forceload remove -3871 10000 -3862 10123
execute if score #rg_jn_murder_mystery switch.data matches 946.. in switch:game run forceload remove -3871 10000 -3862 10123
execute if score #rg_jn_murder_mystery switch.data matches 946.. in minecraft:overworld run forceload remove -3861 10000 -3851 10123
execute if score #rg_jn_murder_mystery switch.data matches 946.. in switch:game run forceload remove -3861 10000 -3851 10123

execute if score #rg_jn_murder_mystery switch.data matches 946.. run tellraw @a[tag=convention.debug] ["",{"nbt":"ParalyaWarning","storage":"switch:main","interpret":true},{"text":" Map '","color":"#FFE60A"},{"text":"Murder Mystery","color":"#FFA600"},{"text":"' regenerated in ","color":"#FFE60A"},{"text":"47","color":"#FFA600"},{"text":"s","color":"#FFE60A"}]
execute if score #rg_jn_murder_mystery switch.data matches 946.. run function switch:engine/log_message/apply {message:"Map `Murder Mystery` just regenerated!"}

execute if score #rg_jn_murder_mystery switch.data matches 946.. run scoreboard players reset #rg_jn_murder_mystery switch.data
execute if score #rg_jn_murder_mystery switch.data matches 1.. run schedule function switch:maps/survival/jn_murder_mystery/regenerate 1t

