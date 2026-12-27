
#> switch:welcome/journey/world/211
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/210_212
#

tp 5317c4-0-0-1-0 2046.091 76.0 -5936.676 -56.012 9.49
execute as 5317c4-0-0-1-0 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-1-0 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-1-2 2056.581 75.162 -5954.148 -76.562 14.025
tp 5317c4-0-0-1-3 2059.283 76.42 -5954.232 111.283 25.299
execute as 5317c4-0-0-1-3 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-3 at @s run particle block{block_state:"minecraft:snow_block"} 2056.5 75.5 -5955.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-3 at @s run summon block_display 2056.0 76.0 -5956.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-4 2044.95 76.797 -5968.266 133.944 57.579
tp 5317c4-0-0-1-5 2044.902 76.0 -5968.136 -18.337 39.579
execute as 5317c4-0-0-1-5 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute as 5317c4-0-0-1-5 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-5 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-1-5 at @s run particle block{block_state:"minecraft:snow_block"} 2045.5 75.5 -5965.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-5 at @s run summon block_display 2045.0 76.0 -5966.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}

