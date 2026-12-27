
#> switch:welcome/journey/world/480
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/479_482
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10037.95,145.62,-11950.3],Rotation:[-87.59f,7.33f],OnGround:0b}
tp 5317c4-0-0-4-0 10050.432 141.0 -11949.235 -0.684 78.612
execute as 5317c4-0-0-4-0 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-4-0 at @s run summon block_display 10050.0 140.0 -11950.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},block_state:"minecraft:jack_o_lantern"}
tp 5317c4-0-0-4-1 10041.249 141.0 -11954.31 -57.107 2.854
execute as 5317c4-0-0-4-1 at @s run item replace entity @s weapon.mainhand with crossbow[charged_projectiles=[{id:"arrow"}],item_model="minecraft:bow"]
execute as 5317c4-0-0-4-1 at @s run summon item_display 10042.1 142.4 -11953.9 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},teleport_duration:4,item:{id:"arrow"},transformation:{translation:[0f,0f,0f],scale:[1.3f,1.3f,1.3f],left_rotation:{axis:[0f,1f,0f],angle:1.5708f},right_rotation:{axis:[0f,0f,1f],angle:0.7854f}},Rotation:[-51f,-10f]}
tp 5317c4-0-0-4-2 10045.554 141.0 -11945.535 88.565 78.47
execute as 5317c4-0-0-4-2 at @s run data modify entity @s pose set value "standing"
tp 5317c4-0-0-4-3 10058.5 144.0 -11954.5 95.052 45.324
tp 5317c4-0-0-4-4 10050.546 141.753 -11955.711 198.672 59.404
tp 5317c4-0-0-4-5 10055.702 141.0 -11945.483 -204.575 23.656

