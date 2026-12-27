
#> switch:welcome/journey/world/202
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/200_203
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2046.79,77.27,-5930.57],Rotation:[178.11f,26.09f],OnGround:1b}
kill 5317c4-0-0-1-1
tp 5317c4-0-0-1-2 2055.061 77.166 -5953.677 -75.895 2.284
tp 5317c4-0-0-1-3 2058.208 76.797 -5952.852 87.753 41.358
execute as 5317c4-0-0-1-3 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-3 at @s run particle block{block_state:"minecraft:snow_block"} 2055.5 75.5 -5952.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-3 at @s run summon block_display 2055.0 76.0 -5953.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-4 2043.478 76.0 -5967.891 71.099 55.098
execute as 5317c4-0-0-1-4 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-4 at @s run particle block{block_state:"minecraft:snow_block"} 2042.5 75.5 -5967.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-4 at @s run summon block_display 2042.0 76.0 -5968.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-5 2042.614 77.024 -5968.8 -71.562 22.313

