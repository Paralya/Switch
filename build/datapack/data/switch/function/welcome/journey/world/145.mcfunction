
#> switch:welcome/journey/world/145
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/143_146
#

tp 5317c4-0-0-1-0 2038.052 76.0 -5936.138 -89.54 37.262
execute as 5317c4-0-0-1-0 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-1-0 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute as 5317c4-0-0-1-0 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-0 at @s run particle block{block_state:"minecraft:snow_block"} 2041.5 75.5 -5936.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-0 at @s run execute positioned 2041.0 75.0 -5937.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute as 5317c4-0-0-1-0 at @s run playsound minecraft:block.snow.break ambient @a[distance=..64] 2041.5 75.5 -5936.5 4 0.8
tp 5317c4-0-0-1-1 2041.963 76.0 -5936.878 -275.671 21.867
tp 5317c4-0-0-1-2 2046.17 76.0 -5949.245 -148.636 -7.967
tp 5317c4-0-0-1-3 2048.771 76.495 -5952.366 37.838 23.655
tp 5317c4-0-0-1-4 2042.751 76.495 -5965.28 109.016 39.791
execute as 5317c4-0-0-1-4 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-4 at @s run particle block{block_state:"minecraft:snow_block"} 2039.5 75.5 -5966.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-4 at @s run summon block_display 2039.0 76.0 -5967.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-5 2037.869 76.42 -5965.5 -73.97 -7.279
execute at @s run playsound block.note_block.harp ambient @s ^387236 ^982438 ^ 100000 0.5297
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1216000 ^ 100000 1

