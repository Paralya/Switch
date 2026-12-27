
#> switch:welcome/journey/world/131
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/131_134
#

tp 5317c4-0-0-1-0 2033.56 76.0 -5937.43 -71.177 17.778
execute as 5317c4-0-0-1-0 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-1-0 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-1-1 2039.245 76.0 -5936.225 -120.243 8.131
execute as 5317c4-0-0-1-1 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-1-1 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-1-2 2044.269 77.001 -5950.208 -125.793 23.521
tp 5317c4-0-0-1-3 2047.188 76.797 -5952.867 62.093 24.432
tp 5317c4-0-0-1-4 2044.35 76.121 -5962.206 119.514 37.445
execute as 5317c4-0-0-1-4 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-4 at @s run particle block{block_state:"minecraft:snow_block"} 2042.5 75.5 -5963.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-4 at @s run summon block_display 2042.0 76.0 -5964.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-5 2039.726 77.024 -5965.821 -52.97 7.788
execute as @s at @s run playsound block.wooden_trapdoor.open ambient @s ~ ~ ~ 1 1.4

