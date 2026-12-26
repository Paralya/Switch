
#> switch:welcome/scenes/pillars/act/4
#
# @executed	at @s
#
# @within	switch:welcome/scenes/pillars/act
#

execute if score @s switch.data matches 457..457 run data modify entity @s pose set value "crouching"
execute if score @s switch.data matches 480..480 run data modify entity @s pose set value "crouching"
execute if score @s switch.data matches 507..507 run data modify entity @s pose set value "crouching"
execute if score @s switch.data matches 476..476 run data modify entity @s pose set value "standing"
execute if score @s switch.data matches 488..488 run data modify entity @s pose set value "standing"
execute if score @s switch.data matches 480..480 run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 504..504 run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 473 run swing @s mainhand whack 6
execute if score @s switch.data matches 473 run summon block_display 10050.0 140.0 -11957.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},block_state:"minecraft:moss_block"}
execute if score @s switch.data matches 475 run item replace entity @s weapon.mainhand with air
execute if score @s switch.data matches 481 run summon item_display ~ ~ ~ {Tags:["global.ignore.kill","switch.welcome.prop"],item:{id:"dead_bush"},item_display:"gui",billboard:"center",brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f]}}
execute if score @s switch.data matches 481 run ride @e[type=item_display,tag=switch.welcome.prop,distance=..0.1,limit=1] mount @s
execute if score @s switch.data matches 482 run execute on passengers run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,0.95f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.7f,1.7f,1.7f]}}
execute if score @s switch.data matches 493 run execute on passengers run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.8f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.3f,0.3f,0.3f]}}
execute if score @s switch.data matches 496 run execute on passengers run kill @s
execute if score @s switch.data matches 496 run item replace entity @s weapon.mainhand with dead_bush

