
#> switch:welcome/journey/world/163
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/162_165
#

tp 5317c4-0-0-1-0 2041.081 76.0 -5937.937 -75.364 36.318
execute as 5317c4-0-0-1-0 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-1-1 2043.066 76.121 -5935.792 -239.149 48.799
tp 5317c4-0-0-1-2 2049.473 76.0 -5950.712 -133.163 30.925
execute as 5317c4-0-0-1-2 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-1-2 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-2 at @s run particle block{block_state:"minecraft:snow_block"} 2052.5 75.5 -5952.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-2 at @s run summon block_display 2052.0 76.0 -5953.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-3 2052.711 76.42 -5952.433 52.344 0.241
tp 5317c4-0-0-1-4 2038.314 76.495 -5966.274 86.958 42.991
tp 5317c4-0-0-1-5 2035.509 76.0 -5966.909 -82.879 -7.391
execute at @s run playsound block.note_block.harp ambient @s ^271807 ^1132643 ^ 100000 0.6674
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1427200 ^ 100000 1

