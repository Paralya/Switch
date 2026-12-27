
#> switch:welcome/journey/world/164
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/162_165
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2041.39,79.0,-5932.72],Rotation:[188.62f,13.0f],OnGround:0b}
tp 5317c4-0-0-1-0 2041.224 76.0 -5937.776 -64.168 31.369
execute as 5317c4-0-0-1-0 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-1-0 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-0 at @s run particle block{block_state:"minecraft:snow_block"} 2043.5 75.5 -5936.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-0 at @s run execute positioned 2043.0 75.0 -5937.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute as 5317c4-0-0-1-0 at @s run playsound minecraft:block.snow.break ambient @a[distance=..64] 2043.5 75.5 -5936.5 4 0.8
tp 5317c4-0-0-1-1 2043.186 76.0 -5935.764 -239.149 48.799
execute as 5317c4-0-0-1-1 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-1 at @s run particle block{block_state:"minecraft:snow_block"} 2041.5 75.5 -5937.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-1 at @s run execute positioned 2041.0 75.0 -5938.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute as 5317c4-0-0-1-1 at @s run playsound minecraft:block.snow.break ambient @a[distance=..64] 2041.5 75.5 -5937.5 4 0.8
tp 5317c4-0-0-1-2 2049.542 76.0 -5951.003 -133.163 30.925
execute as 5317c4-0-0-1-2 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-1-2 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-2 at @s run particle block{block_state:"minecraft:snow_block"} 2051.5 75.5 -5953.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-2 at @s run summon block_display 2051.0 76.0 -5954.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-3 2052.85 76.753 -5952.42 52.344 0.241
tp 5317c4-0-0-1-4 2038.182 76.121 -5966.398 88.859 38.397
tp 5317c4-0-0-1-5 2035.52 76.0 -5967.118 -79.137 -6.886

