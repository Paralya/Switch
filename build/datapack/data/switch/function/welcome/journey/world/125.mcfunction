
#> switch:welcome/journey/world/125
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/124_127
#

tp 5317c4-0-0-1-0 2031.992 77.252 -5938.11 -68.354 34.798
tp 5317c4-0-0-1-1 2037.584 76.0 -5936.273 -86.156 8.383
execute as 5317c4-0-0-1-1 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-1-1 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-1-2 2042.739 76.0 -5950.77 -106.435 9.715
execute as 5317c4-0-0-1-2 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-1-3 2047.075 77.001 -5952.645 68.718 11.139
tp 5317c4-0-0-1-4 2044.713 77.249 -5961.655 124.404 21.75
tp 5317c4-0-0-1-5 2039.781 76.753 -5965.762 -53.566 -0.65
execute as @s at @s run playsound block.wooden_trapdoor.open ambient @s ~ ~ ~ 1 1.1

