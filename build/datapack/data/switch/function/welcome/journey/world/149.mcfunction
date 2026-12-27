
#> switch:welcome/journey/world/149
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/147_149
#

tp 5317c4-0-0-1-0 2038.969 76.0 -5936.102 -97.377 23.202
tp 5317c4-0-0-1-1 2042.034 76.0 -5936.881 -291.106 23.505
tp 5317c4-0-0-1-2 2046.706 76.0 -5948.895 -144.679 -0.04
tp 5317c4-0-0-1-3 2049.608 76.0 -5952.373 41.257 10.951
execute as 5317c4-0-0-1-3 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-1-4 2041.905 76.0 -5965.283 95.708 33.118
execute as 5317c4-0-0-1-4 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-1-4 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-4 at @s run particle block{block_state:"minecraft:snow_block"} 2038.5 75.5 -5965.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-4 at @s run summon block_display 2038.0 76.0 -5966.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-5 2037.304 77.249 -5965.483 -82.672 -2.712
execute at @s run playsound block.note_block.harp ambient @s ^-74659 ^441735 ^ 100000 1.3348
execute at @s run playsound block.note_block.harp ambient @s ^-319146 ^1153463 ^ 100000 1.5874
execute at @s run playsound block.note_block.harp ambient @s ^271807 ^1132643 ^ 100000 0.6674
execute at @s run playsound block.note_block.bass ambient @s ^0 ^1139200 ^ 100000 0.5297
execute at @s run playsound block.note_block.basedrum ambient @s ^0 ^928000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1427200 ^ 100000 1

