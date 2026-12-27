
#> switch:welcome/journey/world/147
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/147_149
#

tp 5317c4-0-0-1-0 2038.705 76.0 -5936.107 -93.477 23.02
execute as 5317c4-0-0-1-0 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-1-1 2042.017 76.0 -5936.88 -279.265 23.609
tp 5317c4-0-0-1-2 2046.39 76.0 -5949.107 -146.794 -6.501
tp 5317c4-0-0-1-3 2049.111 76.0 -5952.358 38.556 21.235
execute as 5317c4-0-0-1-3 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-1-4 2042.407 76.0 -5965.414 98.501 34.624
execute as 5317c4-0-0-1-4 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-1-4 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute as 5317c4-0-0-1-4 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-4 at @s run particle block{block_state:"minecraft:snow_block"} 2040.5 75.5 -5965.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-4 at @s run summon block_display 2040.0 76.0 -5966.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-5 2037.6 77.001 -5965.486 -83.835 -5.93

