
#> switch:welcome/journey/world/169
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/169_172
#

tp 5317c4-0-0-1-0 2042.11 77.249 -5936.646 -44.646 43.101
tp 5317c4-0-0-1-1 2043.992 76.753 -5935.238 -223.382 21.953
tp 5317c4-0-0-1-2 2049.275 76.753 -5952.025 -127.157 19.357
tp 5317c4-0-0-1-3 2053.637 77.177 -5952.301 67.075 19.409
tp 5317c4-0-0-1-4 2038.39 76.0 -5967.146 100.274 13.443
tp 5317c4-0-0-1-5 2035.43 76.0 -5968.134 -70.092 23.903
execute as 5317c4-0-0-1-5 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-5 at @s run particle block{block_state:"minecraft:snow_block"} 2038.5 75.5 -5966.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-5 at @s run summon block_display 2038.0 76.0 -5967.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}

