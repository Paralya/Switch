
#> switch:welcome/journey/world/154
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/154_157
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2038.5,79.16,-5933.53],Rotation:[210.63f,14.76f],OnGround:1b}
tp 5317c4-0-0-1-0 2039.874 77.166 -5936.995 -112.574 34.837
tp 5317c4-0-0-1-1 2042.272 76.753 -5936.387 -297.863 29.3
execute as 5317c4-0-0-1-1 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-1 at @s run particle block{block_state:"minecraft:snow_block"} 2038.5 75.5 -5934.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-1 at @s run execute positioned 2038.0 75.0 -5935.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute as 5317c4-0-0-1-1 at @s run playsound minecraft:block.snow.break ambient @a[distance=..64] 2038.5 75.5 -5934.5 4 0.8
tp 5317c4-0-0-1-2 2047.939 77.166 -5949.281 -144.927 12.676
tp 5317c4-0-0-1-3 2050.73 76.0 -5952.435 42.098 1.921
tp 5317c4-0-0-1-4 2040.449 76.42 -5965.343 108.953 20.619
tp 5317c4-0-0-1-5 2036.484 76.495 -5965.571 -63.758 50.008

