
#> switch:welcome/journey/world/173
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/173_176
#

tp 5317c4-0-0-1-0 2042.689 76.797 -5935.8 -34.268 51.834
execute as 5317c4-0-0-1-0 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-0 at @s run particle block{block_state:"minecraft:snow_block"} 2043.5 75.5 -5933.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-0 at @s run execute positioned 2043.0 75.0 -5934.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute as 5317c4-0-0-1-0 at @s run playsound minecraft:block.snow.break ambient @a[distance=..64] 2043.5 75.5 -5933.5 4 0.8
tp 5317c4-0-0-1-1 2044.502 77.252 -5935.045 -261.611 42.228
tp 5317c4-0-0-1-2 2048.998 77.252 -5952.565 -98.864 -1.315
tp 5317c4-0-0-1-3 2054.25 76.121 -5952.258 80.467 27.427
tp 5317c4-0-0-1-4 2038.954 77.001 -5967.567 103.108 16.715
tp 5317c4-0-0-1-5 2035.098 76.0 -5968.94 -64.001 34.092
execute at @s run playsound block.note_block.harp ambient @s ^387236 ^982438 ^ 100000 0.5297
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1216000 ^ 100000 1

