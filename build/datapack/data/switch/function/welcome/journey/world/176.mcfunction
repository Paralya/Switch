
#> switch:welcome/journey/world/176
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/173_176
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2044.05,78.41,-5931.72],Rotation:[178.35f,9.19f],OnGround:0b}
tp 5317c4-0-0-1-0 2043.225 76.0 -5935.281 -50.979 43.758
execute as 5317c4-0-0-1-0 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-1-0 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute as 5317c4-0-0-1-0 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-0 at @s run particle block{block_state:"minecraft:snow_block"} 2045.5 75.5 -5933.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-0 at @s run execute positioned 2045.0 75.0 -5934.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute as 5317c4-0-0-1-0 at @s run playsound minecraft:block.snow.break ambient @a[distance=..64] 2045.5 75.5 -5933.5 4 0.8
tp 5317c4-0-0-1-1 2044.94 76.797 -5935.005 -258.803 49.486
execute as 5317c4-0-0-1-1 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-1 at @s run particle block{block_state:"minecraft:snow_block"} 2042.5 75.5 -5935.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-1 at @s run execute positioned 2042.0 75.0 -5936.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute as 5317c4-0-0-1-1 at @s run playsound minecraft:block.snow.break ambient @a[distance=..64] 2042.5 75.5 -5935.5 4 0.8
tp 5317c4-0-0-1-2 2048.805 76.797 -5953.011 -84.212 11.496
tp 5317c4-0-0-1-3 2054.472 76.0 -5952.589 74.084 28.367
tp 5317c4-0-0-1-4 2039.344 77.252 -5967.833 104.345 22.206
tp 5317c4-0-0-1-5 2035.313 76.0 -5969.01 -66.024 14.689
execute as 5317c4-0-0-1-5 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0

