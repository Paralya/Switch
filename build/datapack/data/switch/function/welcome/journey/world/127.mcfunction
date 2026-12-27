
#> switch:welcome/journey/world/127
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/124_127
#

tp 5317c4-0-0-1-0 2032.513 77.024 -5937.877 -68.638 39.283
tp 5317c4-0-0-1-1 2038.144 76.0 -5936.233 -84.94 7.78
execute as 5317c4-0-0-1-1 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-1-2 2043.14 76.0 -5950.561 -101.171 20.914
execute as 5317c4-0-0-1-2 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-1-2 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-1-3 2047.116 77.249 -5952.741 69.079 14.694
tp 5317c4-0-0-1-4 2044.586 77.177 -5961.764 128.407 38.342
tp 5317c4-0-0-1-5 2039.759 77.166 -5965.786 -51.893 -2.057
execute as @s at @s run playsound block.wooden_trapdoor.open ambient @s ~ ~ ~ 1 1.2

