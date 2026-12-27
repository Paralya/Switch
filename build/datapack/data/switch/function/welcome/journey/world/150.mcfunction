
#> switch:welcome/journey/world/150
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/150_153
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2037.27,79.06,-5933.85],Rotation:[223.71f,17.48f],OnGround:1b}
tp 5317c4-0-0-1-0 2039.079 76.0 -5936.217 -108.162 23.27
execute as 5317c4-0-0-1-0 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-1-0 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-0 at @s run particle block{block_state:"minecraft:snow_block"} 2042.5 75.5 -5937.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-0 at @s run execute positioned 2042.0 75.0 -5938.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute as 5317c4-0-0-1-0 at @s run playsound minecraft:block.snow.break ambient @a[distance=..64] 2042.5 75.5 -5937.5 4 0.8
tp 5317c4-0-0-1-1 2042.037 76.0 -5936.881 -291.106 23.505
tp 5317c4-0-0-1-2 2046.923 76.0 -5948.856 -144.679 -0.04
execute as 5317c4-0-0-1-2 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-1-3 2049.839 76.0 -5952.385 41.257 10.951
tp 5317c4-0-0-1-4 2041.667 76.0 -5965.152 98.814 30.474
execute as 5317c4-0-0-1-4 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-1-5 2037.147 77.252 -5965.487 -77.462 11.724

