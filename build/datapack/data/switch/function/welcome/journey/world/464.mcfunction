
#> switch:welcome/journey/world/464
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/464_466
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10027.63,150.39,-11950.81],Rotation:[-89.21f,15.11f],OnGround:0b}
tp 5317c4-0-0-4-0 10050.476 141.0 -11946.775 -1.401 79.665
tp 5317c4-0-0-4-1 10042.208 141.0 -11954.387 -43.807 2.754
tp 5317c4-0-0-4-2 10044.485 141.0 -11945.509 88.535 79.104
execute as 5317c4-0-0-4-2 at @s run item replace entity @s weapon.mainhand with beehive
tp 5317c4-0-0-4-3 10058.5 143.0 -11954.5 64.888 50.112
tp 5317c4-0-0-4-4 10050.513 141.0 -11956.641 178.37 79.62
execute as 5317c4-0-0-4-4 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-4-4 at @s run summon block_display 10050.0 140.0 -11957.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},block_state:"minecraft:moss_block"}
tp 5317c4-0-0-4-5 10056.225 141.0 -11945.492 -90.332 79.798

