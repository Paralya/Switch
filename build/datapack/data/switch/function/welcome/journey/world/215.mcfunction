
#> switch:welcome/journey/world/215
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/213_215
#

tp 5317c4-0-0-1-0 2047.173 77.001 -5935.937 -56.876 13.65
tp 5317c4-0-0-1-2 2056.7 73.0 -5954.258 -86.351 -15.854
execute as 5317c4-0-0-1-2 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-1-3 2059.512 77.249 -5954.776 113.481 30.783
tp 5317c4-0-0-1-4 2045.626 76.0 -5968.657 109.696 58.15
tp 5317c4-0-0-1-5 2045.655 76.753 -5967.129 5.343 40.752
execute as 5317c4-0-0-1-5 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-5 at @s run particle block{block_state:"minecraft:snow_block"} 2045.5 75.5 -5963.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-5 at @s run summon block_display 2045.0 76.0 -5964.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute at @s run playsound block.note_block.harp ambient @s ^-15999 ^159198 ^ 100000 1.1892
execute at @s run playsound block.note_block.harp ambient @s ^-523285 ^1327807 ^ 100000 1.8877
execute at @s run playsound block.note_block.harp ambient @s ^316804 ^1007359 ^ 100000 0.5946
execute at @s run playsound block.note_block.bass ambient @s ^0 ^1024000 ^ 100000 1.5874
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1216000 ^ 100000 1

