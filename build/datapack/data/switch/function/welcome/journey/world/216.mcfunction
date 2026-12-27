
#> switch:welcome/journey/world/216
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/216_218
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2047.31,77.11,-5932.6],Rotation:[174.33f,-3.68f],OnGround:0b}
tp 5317c4-0-0-1-0 2047.408 77.166 -5935.778 -56.5 17.012
tp 5317c4-0-0-1-2 2056.7 73.0 -5954.28 -87.482 -19.542
tp 5317c4-0-0-1-3 2059.568 77.252 -5954.908 100.96 42.645
tp 5317c4-0-0-1-4 2045.781 76.0 -5968.832 78.94 56.708
tp 5317c4-0-0-1-5 2045.788 77.001 -5966.905 22.24 47.316
execute as 5317c4-0-0-1-5 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-5 at @s run particle block{block_state:"minecraft:snow_block"} 2044.5 75.5 -5965.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-5 at @s run summon block_display 2044.0 76.0 -5966.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute at @s run playsound block.note_block.harp ambient @s ^-425601 ^1203778 ^ 100000 1.7818

