
#> switch:welcome/journey/world/165
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/162_165
#

tp 5317c4-0-0-1-0 2041.514 76.42 -5937.467 -61.245 30.035
execute as 5317c4-0-0-1-0 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-0 at @s run particle block{block_state:"minecraft:snow_block"} 2044.5 75.5 -5936.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-0 at @s run execute positioned 2044.0 75.0 -5937.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute as 5317c4-0-0-1-0 at @s run playsound minecraft:block.snow.break ambient @a[distance=..64] 2044.5 75.5 -5936.5 4 0.8
tp 5317c4-0-0-1-1 2043.377 76.0 -5935.686 -237.517 46.262
execute as 5317c4-0-0-1-1 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-1-2 2049.585 76.0 -5951.292 -132.588 29.263
execute as 5317c4-0-0-1-2 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-1-2 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-2 at @s run particle block{block_state:"minecraft:snow_block"} 2052.5 75.5 -5953.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-2 at @s run summon block_display 2052.0 76.0 -5954.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-3 2052.997 77.001 -5952.405 54.581 4.312
tp 5317c4-0-0-1-4 2038.078 76.0 -5966.523 94.114 25.292
execute as 5317c4-0-0-1-4 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-1-5 2035.552 76.0 -5967.327 -75.394 -5.047

