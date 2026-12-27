
#> switch:welcome/journey/world/201
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/200_203
#

tp 5317c4-0-0-1-0 2045.422 76.0 -5937.237 -42.612 43.655
execute as 5317c4-0-0-1-0 at @s run data modify entity @s pose set value "crouching"
execute as 5317c4-0-0-1-1 at @s run tp @s ~ ~-400 ~
tp 5317c4-0-0-1-2 2054.799 77.001 -5953.596 -80.205 7.572
tp 5317c4-0-0-1-3 2058.058 77.024 -5952.788 87.753 41.358
execute as 5317c4-0-0-1-3 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-3 at @s run particle block{block_state:"minecraft:snow_block"} 2054.5 75.5 -5952.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-3 at @s run summon block_display 2054.0 76.0 -5953.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-4 2043.233 76.0 -5967.893 72.83 50.376
execute as 5317c4-0-0-1-4 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute as 5317c4-0-0-1-4 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-4 at @s run particle block{block_state:"minecraft:snow_block"} 2041.5 75.5 -5967.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-4 at @s run summon block_display 2041.0 76.0 -5968.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-5 2042.34 77.177 -5968.742 -86.939 -1.153
execute at @s run playsound block.note_block.harp ambient @s ^316804 ^1007359 ^ 100000 0.5946
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1216000 ^ 100000 1

