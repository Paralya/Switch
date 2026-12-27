
#> switch:welcome/journey/world/204
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/204_206
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2046.76,77.25,-5931.19],Rotation:[173.74f,21.42f],OnGround:0b}
tp 5317c4-0-0-1-0 2045.422 76.0 -5937.237 -40.143 59.196
tp 5317c4-0-0-1-2 2055.518 77.252 -5953.819 -74.336 0.404
tp 5317c4-0-0-1-3 2058.512 76.121 -5953.001 99.895 41.709
execute as 5317c4-0-0-1-3 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-3 at @s run particle block{block_state:"minecraft:snow_block"} 2056.5 75.5 -5953.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-3 at @s run summon block_display 2056.0 76.0 -5954.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-4 2043.846 76.753 -5967.943 75.37 54.856
tp 5317c4-0-0-1-5 2043.16 76.495 -5968.902 -58.194 43.401
execute as 5317c4-0-0-1-5 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-5 at @s run particle block{block_state:"minecraft:snow_block"} 2045.5 75.5 -5967.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-5 at @s run summon block_display 2045.0 76.0 -5968.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}

