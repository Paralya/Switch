
#> switch:welcome/journey/world/190
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/188_191
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2046.1,77.56,-5931.14],Rotation:[178.05f,2.61f],OnGround:1b}
tp 5317c4-0-0-1-0 2045.092 76.0 -5936.306 -97.311 36.91
execute as 5317c4-0-0-1-0 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-1-0 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-0 at @s run particle block{block_state:"minecraft:snow_block"} 2048.5 75.5 -5936.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-0 at @s run execute positioned 2048.0 75.0 -5937.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute as 5317c4-0-0-1-0 at @s run playsound minecraft:block.snow.break ambient @a[distance=..64] 2048.5 75.5 -5936.5 4 0.8
tp 5317c4-0-0-1-1 2047.093 76.495 -5934.921 -431.401 31.463
tp 5317c4-0-0-1-2 2051.529 77.166 -5953.02 -111.864 23.954
tp 5317c4-0-0-1-3 2056.178 76.0 -5952.725 98.784 24.499
tp 5317c4-0-0-1-4 2041.695 76.42 -5968.657 81.328 34.088
tp 5317c4-0-0-1-5 2039.125 76.0 -5967.805 -98.051 37.726
execute as 5317c4-0-0-1-5 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0

