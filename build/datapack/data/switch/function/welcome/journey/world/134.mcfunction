
#> switch:welcome/journey/world/134
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/131_134
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2031.62,79.59,-5933.47],Rotation:[238.85f,8.91f],OnGround:1b}
tp 5317c4-0-0-1-0 2034.732 76.753 -5937.017 -73.379 6.945
tp 5317c4-0-0-1-1 2039.912 76.0 -5936.561 -250.331 -2.902
tp 5317c4-0-0-1-2 2044.919 77.252 -5949.944 -137.384 38.528
tp 5317c4-0-0-1-3 2047.313 76.0 -5952.815 49.949 36.4
execute as 5317c4-0-0-1-3 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-3 at @s run particle block{block_state:"minecraft:snow_block"} 2045.5 75.5 -5950.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-3 at @s run summon block_display 2045.0 76.0 -5951.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-4 2044.133 76.0 -5962.883 126.064 27.708
execute as 5317c4-0-0-1-4 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-1-4 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-4 at @s run particle block{block_state:"minecraft:snow_block"} 2040.5 75.5 -5964.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-4 at @s run summon block_display 2040.0 76.0 -5965.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-5 2039.709 76.121 -5965.841 -64.7 41.325

