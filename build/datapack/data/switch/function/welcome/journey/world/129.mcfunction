
#> switch:welcome/journey/world/129
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/128_130
#

tp 5317c4-0-0-1-0 2033.035 76.495 -5937.65 -70.644 22.236
tp 5317c4-0-0-1-1 2038.702 76.0 -5936.183 -84.063 7.88
execute as 5317c4-0-0-1-1 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-1-2 2043.792 76.42 -5950.342 -106.339 21.13
execute as 5317c4-0-0-1-2 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-2 at @s run particle block{block_state:"minecraft:snow_block"} 2047.5 75.5 -5951.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-2 at @s run summon block_display 2047.0 76.0 -5952.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-3 2047.15 77.177 -5952.819 65.319 20.601
tp 5317c4-0-0-1-4 2044.469 76.797 -5961.953 126.54 37.77
execute as 5317c4-0-0-1-4 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-4 at @s run particle block{block_state:"minecraft:snow_block"} 2041.5 75.5 -5963.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-4 at @s run summon block_display 2041.0 76.0 -5964.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-5 2039.741 77.252 -5965.805 -51.541 2.303
execute as @s at @s run playsound block.wooden_trapdoor.open ambient @s ~ ~ ~ 1 1.3

