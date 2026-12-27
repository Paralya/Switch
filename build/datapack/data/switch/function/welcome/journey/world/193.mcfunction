
#> switch:welcome/journey/world/193
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/192_195
#

tp 5317c4-0-0-1-0 2045.347 76.0 -5936.979 -78.46 31.455
execute as 5317c4-0-0-1-0 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-0 at @s run particle block{block_state:"minecraft:snow_block"} 2049.5 75.5 -5936.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-0 at @s run execute positioned 2049.0 75.0 -5937.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute as 5317c4-0-0-1-0 at @s run playsound minecraft:block.snow.break ambient @a[distance=..64] 2049.5 75.5 -5936.5 4 0.8
tp 5317c4-0-0-1-1 2047.59 75.162 -5934.826 -432.289 12.874
tp 5317c4-0-0-1-2 2052.34 77.177 -5953.089 -88.341 20.142
tp 5317c4-0-0-1-3 2056.819 76.0 -5952.661 91.687 3.941
execute as 5317c4-0-0-1-3 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-1-4 2042.045 77.166 -5968.431 76.066 16.961
tp 5317c4-0-0-1-5 2039.982 76.0 -5967.968 -111.753 10.98
execute as 5317c4-0-0-1-5 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0

