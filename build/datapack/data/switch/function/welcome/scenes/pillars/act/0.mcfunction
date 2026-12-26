
#> switch:welcome/scenes/pillars/act/0
#
# @executed	at @s
#
# @within	switch:welcome/scenes/pillars/act
#

execute if score @s switch.data matches 1 run summon item_display 10050.5 110.0 -11940.5 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},item:{id:"stone",components:{item_model:"switch:welcome/pillar"}},width:3f,height:32f,view_range:8f,transformation:{translation:[0f,15.5f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.002f,10.3333f,1.002f]}}
execute if score @s switch.data matches 1 run summon item_display 10041.5 110.0 -11945.5 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},item:{id:"stone",components:{item_model:"switch:welcome/pillar"}},width:3f,height:32f,view_range:8f,transformation:{translation:[0f,15.5f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.002f,10.3333f,1.002f]}}
execute if score @s switch.data matches 1 run summon item_display 10041.5 110.0 -11954.5 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},item:{id:"stone",components:{item_model:"switch:welcome/pillar"}},width:3f,height:32f,view_range:8f,transformation:{translation:[0f,15.5f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.002f,10.3333f,1.002f]}}
execute if score @s switch.data matches 1 run summon item_display 10050.5 110.0 -11959.5 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},item:{id:"stone",components:{item_model:"switch:welcome/pillar"}},width:3f,height:32f,view_range:8f,transformation:{translation:[0f,15.5f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.002f,10.3333f,1.002f]}}
execute if score @s switch.data matches 1 run summon item_display 10058.5 110.0 -11954.5 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},item:{id:"stone",components:{item_model:"switch:welcome/pillar"}},width:3f,height:32f,view_range:8f,transformation:{translation:[0f,15.5f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.002f,10.3333f,1.002f]}}
execute if score @s switch.data matches 1 run summon item_display 10058.5 110.0 -11945.5 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},item:{id:"stone",components:{item_model:"switch:welcome/pillar"}},width:3f,height:32f,view_range:8f,transformation:{translation:[0f,15.5f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.002f,10.3333f,1.002f]}}
execute if score @s switch.data matches 1..1 run data modify entity @s pose set value "crouching"
execute if score @s switch.data matches 11..11 run data modify entity @s pose set value "crouching"
execute if score @s switch.data matches 18..18 run data modify entity @s pose set value "crouching"
execute if score @s switch.data matches 25..25 run data modify entity @s pose set value "crouching"
execute if score @s switch.data matches 32..32 run data modify entity @s pose set value "crouching"
execute if score @s switch.data matches 7..7 run data modify entity @s pose set value "standing"
execute if score @s switch.data matches 14..14 run data modify entity @s pose set value "standing"
execute if score @s switch.data matches 21..21 run data modify entity @s pose set value "standing"
execute if score @s switch.data matches 28..28 run data modify entity @s pose set value "standing"
execute if score @s switch.data matches 39..39 run data modify entity @s pose set value "standing"
execute if score @s switch.data matches 15..15 run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 25..25 run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 40..40 run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 80..80 run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 92..92 run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 5 run swing @s mainhand whack 6
execute if score @s switch.data matches 5 run summon block_display 10050.0 140.0 -11946.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},block_state:"minecraft:jukebox"}
execute if score @s switch.data matches 7 run item replace entity @s weapon.mainhand with sponge
execute if score @s switch.data matches 12 run swing @s mainhand whack 6
execute if score @s switch.data matches 12 run summon block_display 10050.0 140.0 -11947.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},block_state:"minecraft:sponge"}
execute if score @s switch.data matches 14 run item replace entity @s weapon.mainhand with target
execute if score @s switch.data matches 19 run swing @s mainhand whack 6
execute if score @s switch.data matches 19 run summon block_display 10050.0 140.0 -11948.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},block_state:"minecraft:target"}
execute if score @s switch.data matches 21 run item replace entity @s weapon.mainhand with tnt
execute if score @s switch.data matches 26 run swing @s mainhand whack 6
execute if score @s switch.data matches 26 run summon block_display 10050.0 140.0 -11949.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},block_state:"minecraft:tnt"}
execute if score @s switch.data matches 28 run item replace entity @s weapon.mainhand with jack_o_lantern
execute if score @s switch.data matches 33 run swing @s mainhand whack 6
execute if score @s switch.data matches 33 run summon block_display 10050.0 140.0 -11950.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},block_state:"minecraft:jack_o_lantern"}
execute if score @s switch.data matches 35 run item replace entity @s weapon.mainhand with slime_block
execute if score @s switch.data matches 25 run summon item_display ~ ~ ~ {Tags:["global.ignore.kill","switch.welcome.prop"],item:{id:"water_bucket"},item_display:"gui",billboard:"center",brightness:{sky:15,block:15},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0f,0f,0f]}}
execute if score @s switch.data matches 25 run ride @e[type=item_display,tag=switch.welcome.prop,distance=..0.1,limit=1] mount @s
execute if score @s switch.data matches 26 run execute on passengers run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,0.95f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.7f,1.7f,1.7f]}}
execute if score @s switch.data matches 37 run execute on passengers run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.8f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[0.3f,0.3f,0.3f]}}
execute if score @s switch.data matches 40 run execute on passengers run kill @s
execute if score @s switch.data matches 47 run damage @s 1
execute if score @s switch.data matches 55 run item replace entity @s weapon.mainhand with water_bucket
execute if score @s switch.data matches 80 run swing @s mainhand whack 6
execute if score @s switch.data matches 80 run summon item_display 10047.5 111.5 -11951.5 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},item:{id:"stone",components:{item_model:"switch:welcome/water"}}}
execute if score @s switch.data matches 80 run item replace entity @s weapon.mainhand with bucket
execute if score @s switch.data matches 82 run particle splash ~ ~0.9 ~ 0.3 0.1 0.3 0.1 90 force @a[distance=..64]
execute if score @s switch.data matches 86 run swing @s mainhand whack 6
execute if score @s switch.data matches 86 run kill @e[type=item_display,tag=switch.welcome.prop,distance=..2]
execute if score @s switch.data matches 86 run item replace entity @s weapon.mainhand with water_bucket

