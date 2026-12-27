
#> switch:welcome/journey/world/458
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/456_459
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10021.98,152.58,-11951.08],Rotation:[-90.0f,16.24f],OnGround:1b}
tp 5317c4-0-0-4-0 10050.492 141.0 -11945.924 -0.83 80.189
execute as 5317c4-0-0-4-0 at @s run data modify entity @s pose set value "crouching"
tp 5317c4-0-0-4-1 10042.196 141.0 -11954.391 -41.896 2.855
tp 5317c4-0-0-4-2 10044.291 141.0 -11945.503 89.485 79.194
tp 5317c4-0-0-4-3 10058.5 143.001 -11954.5 90.225 89.387
tp 5317c4-0-0-4-4 10050.506 141.0 -11956.815 179.236 79.388
tp 5317c4-0-0-4-5 10056.915 141.0 -11945.495 -90.142 80.455
execute as 5317c4-0-0-4-5 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-4-5 at @s run summon block_display 10056.0 140.0 -11946.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},block_state:"minecraft:bamboo_block"}

