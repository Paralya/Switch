
#> switch:welcome/scenes/pillars/act/1
#
# @executed	at @s
#
# @within	switch:welcome/scenes/pillars/act
#

execute if score @s switch.data matches 145..145 run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 115 run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow"]
execute if score @s switch.data matches 147 run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="minecraft:bow"]
execute if score @s switch.data matches 139 run summon item_display ~ ~ ~ {Tags:["global.ignore.kill","switch.welcome.prop"],item:{id:"cake"},item_display:"gui",billboard:"center",brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f]}}
execute if score @s switch.data matches 139 run ride @e[type=item_display,tag=switch.welcome.prop,distance=..0.1,limit=1] mount @s
execute if score @s switch.data matches 140 run execute on passengers run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,0.95f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.7f,1.7f,1.7f]}}
execute if score @s switch.data matches 151 run execute on passengers run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.8f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.3f,0.3f,0.3f]}}
execute if score @s switch.data matches 154 run execute on passengers run kill @s
execute if score @s switch.data matches 147 run summon item_display 10042.1 142.4 -11953.9 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},teleport_duration:4,item:{id:"arrow"},transformation:{translation:[0f,0f,0f],scale:[1.3f,1.3f,1.3f],left_rotation:{axis:[0f,1f,0f],angle:1.5708f},right_rotation:{axis:[0f,0f,1f],angle:0.7854f}},Rotation:[-51f,-10f]}
execute if score @s switch.data matches 148 run execute positioned 10042.1 142.4 -11953.9 run tp @e[type=item_display,tag=switch.welcome.prop,distance=..0.5] 10049.7 140.6 -11947.7

