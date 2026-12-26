
#> switch:welcome/scenes/pillars/act/3
#
# @executed	at @s
#
# @within	switch:welcome/scenes/pillars/act
#

execute if score @s switch.data matches 354 run swing @s mainhand whack 6
execute if score @s switch.data matches 354 run summon block_display 10058.0 142.0 -11955.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},block_state:"minecraft:red_wool"}
execute if score @s switch.data matches 356 run item replace entity @s weapon.mainhand with chiseled_bookshelf
execute if score @s switch.data matches 369 run swing @s mainhand whack 6
execute if score @s switch.data matches 369 run summon block_display 10058.0 143.0 -11955.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},block_state:"minecraft:chiseled_bookshelf"}
execute if score @s switch.data matches 371 run item replace entity @s weapon.mainhand with honeycomb_block
execute if score @s switch.data matches 385 run swing @s mainhand whack 6
execute if score @s switch.data matches 385 run summon block_display 10058.0 144.0 -11955.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},block_state:"minecraft:honeycomb_block"}
execute if score @s switch.data matches 387 run item replace entity @s weapon.mainhand with gold_block
execute if score @s switch.data matches 367 run summon item_display ~ ~ ~ {Tags:["global.ignore.kill","switch.welcome.prop"],item:{id:"golden_apple"},item_display:"gui",billboard:"center",brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f]}}
execute if score @s switch.data matches 367 run ride @e[type=item_display,tag=switch.welcome.prop,distance=..0.1,limit=1] mount @s
execute if score @s switch.data matches 368 run execute on passengers run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,0.95f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.7f,1.7f,1.7f]}}
execute if score @s switch.data matches 379 run execute on passengers run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.8f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.3f,0.3f,0.3f]}}
execute if score @s switch.data matches 382 run execute on passengers run kill @s

