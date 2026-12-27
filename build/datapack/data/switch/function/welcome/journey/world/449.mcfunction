
#> switch:welcome/journey/world/449
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/448_451
#

function switch:utils/read_profile
function switch:welcome/scenes/pillars with storage switch:temp
tp 5317c4-0-0-4-0 10050.5 141.0 -11944.798 0.211 79.081
execute as 5317c4-0-0-4-0 at @s run summon item_display 10050.5 110.0 -11940.5 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},item:{id:"stone",components:{item_model:"switch:welcome/pillar"}},width:3f,height:32f,view_range:8f,transformation:{translation:[0f,15.5f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.002f,10.3333f,1.002f]}}
execute as 5317c4-0-0-4-0 at @s run summon item_display 10041.5 110.0 -11945.5 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},item:{id:"stone",components:{item_model:"switch:welcome/pillar"}},width:3f,height:32f,view_range:8f,transformation:{translation:[0f,15.5f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.002f,10.3333f,1.002f]}}
execute as 5317c4-0-0-4-0 at @s run summon item_display 10041.5 110.0 -11954.5 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},item:{id:"stone",components:{item_model:"switch:welcome/pillar"}},width:3f,height:32f,view_range:8f,transformation:{translation:[0f,15.5f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.002f,10.3333f,1.002f]}}
execute as 5317c4-0-0-4-0 at @s run summon item_display 10050.5 110.0 -11959.5 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},item:{id:"stone",components:{item_model:"switch:welcome/pillar"}},width:3f,height:32f,view_range:8f,transformation:{translation:[0f,15.5f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.002f,10.3333f,1.002f]}}
execute as 5317c4-0-0-4-0 at @s run summon item_display 10058.5 110.0 -11954.5 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},item:{id:"stone",components:{item_model:"switch:welcome/pillar"}},width:3f,height:32f,view_range:8f,transformation:{translation:[0f,15.5f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.002f,10.3333f,1.002f]}}
execute as 5317c4-0-0-4-0 at @s run summon item_display 10058.5 110.0 -11945.5 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},item:{id:"stone",components:{item_model:"switch:welcome/pillar"}},width:3f,height:32f,view_range:8f,transformation:{translation:[0f,15.5f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[1.002f,10.3333f,1.002f]}}
execute as 5317c4-0-0-4-0 at @s run data modify entity @s pose set value "crouching"
tp 5317c4-0-0-4-0 10050.501 141.0 -11944.881 0.398 79.696
tp 5317c4-0-0-4-1 10041.627 141.0 -11954.405 -56.415 0.548
execute as 5317c4-0-0-4-1 at @s run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="switch:welcome/drawn_bow"]
tp 5317c4-0-0-4-1 10041.67 141.0 -11954.409 -46.503 1.769
tp 5317c4-0-0-4-2 10043.798 141.0 -11945.5 89.865 78.847
execute as 5317c4-0-0-4-2 at @s run data modify entity @s pose set value "crouching"
tp 5317c4-0-0-4-2 10043.881 141.0 -11945.501 89.71 79.215
tp 5317c4-0-0-4-3 10058.5 142.0 -11954.5 97.988 87.26
tp 5317c4-0-0-4-3 10058.5 142.0 -11954.5 92.424 89.613
tp 5317c4-0-0-4-4 10050.5 141.0 -11957.502 179.866 78.506
execute as 5317c4-0-0-4-4 at @s run data modify entity @s pose set value "crouching"
tp 5317c4-0-0-4-4 10050.5 141.0 -11957.419 179.723 78.713
tp 5317c4-0-0-4-5 10057.602 141.0 -11945.5 -89.964 79.062
execute as 5317c4-0-0-4-5 at @s run data modify entity @s pose set value "crouching"
tp 5317c4-0-0-4-5 10057.519 141.0 -11945.5 -90.272 79.784
execute at @s run playsound block.barrel.open ambient @s ^0 ^480000 ^ 100000 0.5

