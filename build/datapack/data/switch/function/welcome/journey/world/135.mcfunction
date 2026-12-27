
#> switch:welcome/journey/world/135
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/135_138
#

tp 5317c4-0-0-1-0 2035.032 77.001 -5936.917 -73.379 6.945
tp 5317c4-0-0-1-1 2040.109 76.0 -5936.673 -256.45 -3.809
tp 5317c4-0-0-1-2 2045.126 77.177 -5949.845 -140.462 42.072
execute as 5317c4-0-0-1-2 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-2 at @s run particle block{block_state:"minecraft:snow_block"} 2046.5 75.5 -5952.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-2 at @s run summon block_display 2046.0 76.0 -5953.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-3 2047.428 76.0 -5952.716 45.694 34.387
tp 5317c4-0-0-1-4 2044.08 76.0 -5963.159 127.804 24.953
execute as 5317c4-0-0-1-4 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-1-5 2039.704 76.0 -5965.846 -64.7 41.325

