
#> switch:welcome/journey/world/187
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/185_187
#

tp 5317c4-0-0-1-0 2044.693 76.495 -5935.749 -116.163 49.373
tp 5317c4-0-0-1-1 2046.698 77.177 -5934.96 -399.698 37.138
tp 5317c4-0-0-1-2 2050.723 76.42 -5952.98 -118.681 23.985
execute as 5317c4-0-0-1-2 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-2 at @s run particle block{block_state:"minecraft:snow_block"} 2053.5 75.5 -5954.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-2 at @s run summon block_display 2053.0 76.0 -5955.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-3 2055.554 76.0 -5952.884 105.881 45.467
tp 5317c4-0-0-1-4 2041.205 76.0 -5968.919 95.463 31.624
tp 5317c4-0-0-1-5 2038.179 76.121 -5967.933 -93.687 39.732
execute as 5317c4-0-0-1-5 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-5 at @s run particle block{block_state:"minecraft:snow_block"} 2040.5 75.5 -5968.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-5 at @s run summon block_display 2040.0 76.0 -5969.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute at @s run playsound block.note_block.harp ambient @s ^-26664 ^157763 ^ 100000 1.3348
execute at @s run playsound block.note_block.harp ambient @s ^-475735 ^1345577 ^ 100000 1.7818
execute at @s run playsound block.note_block.harp ambient @s ^387236 ^982438 ^ 100000 0.5297
execute at @s run playsound block.note_block.bass ambient @s ^0 ^1024000 ^ 100000 1.7818
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1216000 ^ 100000 1

