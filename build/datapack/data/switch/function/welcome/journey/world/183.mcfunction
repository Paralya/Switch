
#> switch:welcome/journey/world/183
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/181_184
#

tp 5317c4-0-0-1-0 2044.242 77.252 -5935.286 -105.292 54.236
tp 5317c4-0-0-1-1 2046.212 77.001 -5934.935 -280.345 31.808
tp 5317c4-0-0-1-2 2049.475 76.0 -5953.172 -114.365 30.4
execute as 5317c4-0-0-1-2 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-1-3 2054.754 76.0 -5953.099 105.399 21.965
execute as 5317c4-0-0-1-3 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-3 at @s run particle block{block_state:"minecraft:snow_block"} 2050.5 75.5 -5954.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-3 at @s run summon block_display 2050.0 76.0 -5955.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-4 2040.49 76.0 -5968.54 109.474 30.541
execute as 5317c4-0-0-1-4 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-1-5 2037.167 77.177 -5968.293 -69.596 34.597

