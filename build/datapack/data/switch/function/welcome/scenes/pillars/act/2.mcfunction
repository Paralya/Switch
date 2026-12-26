
#> switch:welcome/scenes/pillars/act/2
#
# @executed	at @s
#
# @within	switch:welcome/scenes/pillars/act
#

execute if score @s switch.data matches 229..229 run data modify entity @s pose set value "crouching"
execute if score @s switch.data matches 250..250 run data modify entity @s pose set value "crouching"
execute if score @s switch.data matches 265..265 run data modify entity @s pose set value "crouching"
execute if score @s switch.data matches 279..279 run data modify entity @s pose set value "crouching"
execute if score @s switch.data matches 246..246 run data modify entity @s pose set value "standing"
execute if score @s switch.data matches 261..261 run data modify entity @s pose set value "standing"
execute if score @s switch.data matches 275..275 run data modify entity @s pose set value "standing"
execute if score @s switch.data matches 258..258 run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 278..278 run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 243 run swing @s mainhand whack 6
execute if score @s switch.data matches 243 run summon block_display 10044.0 140.0 -11946.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},block_state:"minecraft:coal_ore"}
execute if score @s switch.data matches 245 run item replace entity @s weapon.mainhand with beehive
execute if score @s switch.data matches 258 run swing @s mainhand whack 6
execute if score @s switch.data matches 258 run summon block_display 10045.0 140.0 -11946.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},block_state:"minecraft:beehive"}
execute if score @s switch.data matches 260 run item replace entity @s weapon.mainhand with loom
execute if score @s switch.data matches 272 run swing @s mainhand whack 6
execute if score @s switch.data matches 272 run summon block_display 10046.0 140.0 -11946.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},block_state:"minecraft:loom"}
execute if score @s switch.data matches 274 run item replace entity @s weapon.mainhand with diamond_ore
execute if score @s switch.data matches 253 run summon item_display ~ ~ ~ {Tags:["global.ignore.kill","switch.welcome.prop"],item:{id:"trident"},item_display:"gui",billboard:"center",brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f]}}
execute if score @s switch.data matches 253 run ride @e[type=item_display,tag=switch.welcome.prop,distance=..0.1,limit=1] mount @s
execute if score @s switch.data matches 254 run execute on passengers run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,0.95f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.7f,1.7f,1.7f]}}
execute if score @s switch.data matches 265 run execute on passengers run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.8f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.3f,0.3f,0.3f]}}
execute if score @s switch.data matches 268 run execute on passengers run kill @s

