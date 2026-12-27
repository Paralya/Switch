
#> switch:welcome/journey/world/179
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/177_180
#

tp 5317c4-0-0-1-0 2043.817 76.753 -5935.076 -67.691 37.766
execute as 5317c4-0-0-1-0 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-0 at @s run particle block{block_state:"minecraft:snow_block"} 2046.5 75.5 -5933.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-0 at @s run execute positioned 2046.0 75.0 -5934.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute as 5317c4-0-0-1-0 at @s run playsound minecraft:block.snow.break ambient @a[distance=..64] 2046.5 75.5 -5933.5 4 0.8
tp 5317c4-0-0-1-1 2045.428 76.0 -5934.943 -260.364 49.809
execute as 5317c4-0-0-1-1 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-1-2 2048.718 76.0 -5953.341 -98.17 22.053
execute as 5317c4-0-0-1-2 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-1-2 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-1-3 2054.272 76.0 -5953.124 57.389 24.541
tp 5317c4-0-0-1-4 2039.781 76.797 -5968.116 105.472 43.725
tp 5317c4-0-0-1-5 2036.185 77.001 -5968.674 -68.048 -4.621

