
#> switch:welcome/journey/world/177
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/177_180
#

tp 5317c4-0-0-1-0 2043.511 76.0 -5935.084 -64.231 38.89
execute as 5317c4-0-0-1-0 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-1-0 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-0 at @s run particle block{block_state:"minecraft:snow_block"} 2045.5 75.5 -5934.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-0 at @s run execute positioned 2045.0 75.0 -5935.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute as 5317c4-0-0-1-0 at @s run playsound minecraft:block.snow.break ambient @a[distance=..64] 2045.5 75.5 -5934.5 4 0.8
tp 5317c4-0-0-1-1 2045.098 76.495 -5934.986 -258.057 51.566
execute as 5317c4-0-0-1-1 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-1 at @s run particle block{block_state:"minecraft:snow_block"} 2043.5 75.5 -5935.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-1 at @s run execute positioned 2043.0 75.0 -5936.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute as 5317c4-0-0-1-1 at @s run playsound minecraft:block.snow.break ambient @a[distance=..64] 2043.5 75.5 -5935.5 4 0.8
tp 5317c4-0-0-1-2 2048.748 76.495 -5953.138 -84.212 11.496
tp 5317c4-0-0-1-3 2054.436 76.0 -5952.765 61.824 25.141
execute as 5317c4-0-0-1-3 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-3 at @s run particle block{block_state:"minecraft:snow_block"} 2051.5 75.5 -5950.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-3 at @s run summon block_display 2051.0 76.0 -5951.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-4 2039.485 77.177 -5967.926 104.843 31.783
tp 5317c4-0-0-1-5 2035.706 76.42 -5968.859 -67.629 -0.628
execute at @s run playsound block.note_block.harp ambient @s ^-74659 ^441735 ^ 100000 1.3348
execute at @s run playsound block.note_block.harp ambient @s ^-398934 ^1128354 ^ 100000 1.7818
execute at @s run playsound block.note_block.harp ambient @s ^-389973 ^1409445 ^ 100000 1.5874
execute at @s run playsound block.note_block.harp ambient @s ^271807 ^1132643 ^ 100000 0.6674
execute at @s run playsound block.note_block.bass ambient @s ^0 ^1139200 ^ 100000 0.8909
execute at @s run playsound block.note_block.basedrum ambient @s ^0 ^928000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1427200 ^ 100000 1

