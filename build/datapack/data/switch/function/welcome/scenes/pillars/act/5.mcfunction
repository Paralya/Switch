
#> switch:welcome/scenes/pillars/act/5
#
# @executed	at @s
#
# @within	switch:welcome/scenes/pillars/act
#

execute if score @s switch.data matches 571..571 run data modify entity @s pose set value "crouching"
execute if score @s switch.data matches 588..588 run data modify entity @s pose set value "crouching"
execute if score @s switch.data matches 584..584 run data modify entity @s pose set value "standing"
execute if score @s switch.data matches 604..604 run data modify entity @s pose set value "standing"
execute if score @s switch.data matches 588..588 run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 615..615 run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 634..634 run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 581 run swing @s mainhand whack 6
execute if score @s switch.data matches 581 run summon block_display 10056.0 140.0 -11946.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},block_state:"minecraft:bamboo_block"}
execute if score @s switch.data matches 583 run item replace entity @s weapon.mainhand with air
execute if score @s switch.data matches 595 run summon item_display ~ ~ ~ {Tags:["global.ignore.kill","switch.welcome.prop"],item:{id:"wind_charge"},item_display:"gui",billboard:"center",brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f]}}
execute if score @s switch.data matches 595 run ride @e[type=item_display,tag=switch.welcome.prop,distance=..0.1,limit=1] mount @s
execute if score @s switch.data matches 596 run execute on passengers run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,0.95f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.7f,1.7f,1.7f]}}
execute if score @s switch.data matches 607 run execute on passengers run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.8f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.3f,0.3f,0.3f]}}
execute if score @s switch.data matches 610 run execute on passengers run kill @s
execute if score @s switch.data matches 610 run item replace entity @s weapon.mainhand with wind_charge
execute if score @s switch.data matches 612 run swing @s mainhand whack 6
execute if score @s switch.data matches 612 run item replace entity @s weapon.mainhand with air
execute if score @s switch.data matches 612 run summon item_display 10055.6 142.4 -11945.4 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},teleport_duration:5,item:{id:"wind_charge"},billboard:"center",transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.9f,0.9f,0.9f]}}
execute if score @s switch.data matches 613 run execute positioned 10055.6 142.4 -11945.4 run tp @e[type=item_display,tag=switch.welcome.prop,distance=..0.5] 10050.9 142 -11948.8
execute if score @s switch.data matches 617 run particle gust_emitter_small 10050.9 142 -11948.8 0 0 0 0 1 force @a[distance=..64]
execute if score @s switch.data matches 617 run kill @e[type=item_display,tag=switch.welcome.prop,x=10050.9,y=142,z=-11948.8,distance=..0.5]

