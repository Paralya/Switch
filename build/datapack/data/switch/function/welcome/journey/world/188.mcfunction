
#> switch:welcome/journey/world/188
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/188_191
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2045.9,77.64,-5931.25],Rotation:[178.0f,2.1f],OnGround:0b}
tp 5317c4-0-0-1-0 2044.803 76.121 -5935.898 -116.163 49.373
tp 5317c4-0-0-1-1 2046.816 77.024 -5934.954 -426.039 32.493
tp 5317c4-0-0-1-2 2050.993 76.753 -5952.984 -114.58 24.743
tp 5317c4-0-0-1-3 2055.76 76.0 -5952.826 105.881 45.467
execute as 5317c4-0-0-1-3 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-3 at @s run particle block{block_state:"minecraft:snow_block"} 2054.5 75.5 -5953.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-3 at @s run summon block_display 2054.0 76.0 -5954.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-4 2041.36 76.0 -5968.859 84.255 33.4
tp 5317c4-0-0-1-5 2038.438 76.0 -5967.863 -96.469 40.501
execute as 5317c4-0-0-1-5 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute as 5317c4-0-0-1-5 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-5 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-1-5 at @s run particle block{block_state:"minecraft:snow_block"} 2041.5 75.5 -5968.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-5 at @s run summon block_display 2041.0 76.0 -5969.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute at @s run playsound block.note_block.harp ambient @s ^-212778 ^1258945 ^ 100000 1.3348

