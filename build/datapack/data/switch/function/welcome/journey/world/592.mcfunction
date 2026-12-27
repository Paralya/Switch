
#> switch:welcome/journey/world/592
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/591_594
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[6058.0,121.74,10059.78],Rotation:[-43.36f,6.56f],OnGround:0b}
tp 5317c4-0-0-5-0 6060.059 120.0 10061.293 7.47 3.432
tp 5317c4-0-0-5-1 6062.385 120.0 10061.903 23.266 4.247
tp 5317c4-0-0-5-2 6058.801 120.0 10068.222 189.771 4.204
execute as 5317c4-0-0-5-2 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-5-2 at @s run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-5-3 6067.114 121.001 10061.222 76.246 9.277
tp 5317c4-0-0-5-4 6046.0 120.0 10050.5 -91.118 3.5
tp 5317c4-0-0-5-5 6074.0 120.0 10050.5 92.388 3.53

