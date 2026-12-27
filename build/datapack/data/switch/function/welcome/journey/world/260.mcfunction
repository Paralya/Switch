
#> switch:welcome/journey/world/260
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/259_261
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10034.61,134.56,-9972.0],Rotation:[-12.53f,-1.38f],OnGround:0b}
tp 5317c4-0-0-2-0 10036.633 132.0 -9974.668 -10.71 -4.545
tp 5317c4-0-0-2-1 10031.12 133.024 -9974.493 -37.877 -1.388
tp 5317c4-0-0-2-2 10040.175 132.0 -9975.423 38.503 4.2
tp 5317c4-0-0-2-3 10038.014 134.0 -9958.924 142.447 4.864
tp 5317c4-0-0-2-4 10043.951 134.753 -9959.06 86.564 9.626
tp 5317c4-0-0-2-5 10028.537 134.654 -9955.334 -173.494 10.146
tp 5317c4-0-0-2-6 10028.774 130.736 -9959.566 -87.069 10.964
tp 5317c4-0-0-2-7 10049.69 126.0 -9958.731 87.511 10.235
execute as 5317c4-0-0-2-7 at @s run particle block{block_state:"minecraft:light_blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-8 10026.273 122.0 -9958.495 -88.835 9.093
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-2-8 at @s run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3

