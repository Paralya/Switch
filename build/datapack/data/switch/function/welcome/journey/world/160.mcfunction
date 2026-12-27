
#> switch:welcome/journey/world/160
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/158_161
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2040.27,79.17,-5933.04],Rotation:[195.18f,13.0f],OnGround:0b}
tp 5317c4-0-0-1-0 2040.644 76.495 -5937.888 -89.483 42.006
tp 5317c4-0-0-1-1 2042.741 77.024 -5935.854 -278.284 51.244
tp 5317c4-0-0-1-2 2049.09 76.495 -5950.068 -154.667 38.527
execute as 5317c4-0-0-1-2 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-2 at @s run particle block{block_state:"minecraft:snow_block"} 2050.5 75.5 -5953.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-2 at @s run summon block_display 2050.0 76.0 -5954.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-3 2052.052 76.0 -5952.471 46.664 -6.587
tp 5317c4-0-0-1-4 2038.888 77.177 -5965.928 91.228 16.76
tp 5317c4-0-0-1-5 2035.671 76.0 -5966.315 -68.995 12.673
execute as 5317c4-0-0-1-5 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute at @s run playsound block.note_block.harp ambient @s ^-212778 ^1258945 ^ 100000 1.3348

