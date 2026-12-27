
#> switch:welcome/journey/world/181
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/181_184
#

tp 5317c4-0-0-1-0 2044.027 77.166 -5935.146 -86.492 47.209
tp 5317c4-0-0-1-1 2045.912 76.42 -5934.923 -278.038 34.142
tp 5317c4-0-0-1-2 2049.014 76.0 -5953.327 -112.129 31.98
execute as 5317c4-0-0-1-2 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-1-3 2054.422 76.0 -5953.171 81.394 22.468
tp 5317c4-0-0-1-4 2040.092 76.121 -5968.31 106.312 41.112
execute as 5317c4-0-0-1-4 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-4 at @s run particle block{block_state:"minecraft:snow_block"} 2037.5 75.5 -5969.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-4 at @s run summon block_display 2037.0 76.0 -5970.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-5 2036.673 77.249 -5968.484 -68.822 14.973

