
#> switch:welcome/journey/world/170
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/169_172
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2042.85,78.71,-5932.23],Rotation:[182.28f,12.65f],OnGround:1b}
tp 5317c4-0-0-1-0 2042.247 77.252 -5936.431 -44.646 43.101
tp 5317c4-0-0-1-1 2044.11 77.001 -5935.169 -227.34 24.654
tp 5317c4-0-0-1-2 2049.202 77.001 -5952.148 -114.644 8.175
tp 5317c4-0-0-1-3 2053.806 77.024 -5952.26 78.34 22.96
tp 5317c4-0-0-1-4 2038.553 76.0 -5967.277 101.405 11.672
tp 5317c4-0-0-1-5 2035.347 76.0 -5968.334 -69.48 27.245
execute as 5317c4-0-0-1-5 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-5 at @s run particle block{block_state:"minecraft:snow_block"} 2038.5 75.5 -5967.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-5 at @s run summon block_display 2038.0 76.0 -5968.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute at @s run playsound block.note_block.harp ambient @s ^-39917 ^1196134 ^ 100000 1.0595
execute at @s run playsound block.note_block.harp ambient @s ^-243708 ^1441950 ^ 100000 1.3348
execute at @s run playsound block.note_block.harp ambient @s ^271807 ^1132643 ^ 100000 0.6674
execute at @s run playsound block.note_block.snare ambient @s ^0 ^960000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1427200 ^ 100000 1

