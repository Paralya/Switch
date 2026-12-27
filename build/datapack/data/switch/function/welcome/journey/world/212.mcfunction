
#> switch:welcome/journey/world/212
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/210_212
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2046.86,77.16,-5932.56],Rotation:[167.38f,2.11f],OnGround:0b}
tp 5317c4-0-0-1-0 2046.311 76.0 -5936.522 -56.012 9.49
execute as 5317c4-0-0-1-0 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-1-2 2056.683 74.58 -5954.179 -76.562 14.025
tp 5317c4-0-0-1-3 2059.335 76.753 -5954.359 115.298 26.728
tp 5317c4-0-0-1-4 2045.116 76.495 -5968.333 136.436 57.375
tp 5317c4-0-0-1-5 2045.119 76.0 -5967.956 -3.058 38.909
execute as 5317c4-0-0-1-5 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-5 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-1-5 at @s run particle block{block_state:"minecraft:snow_block"} 2045.5 75.5 -5964.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-5 at @s run summon block_display 2045.0 76.0 -5965.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute at @s run playsound block.note_block.harp ambient @s ^-119466 ^431777 ^ 100000 1.5874
execute at @s run playsound block.note_block.harp ambient @s ^155307 ^1154400 ^ 100000 0.7937
execute at @s run playsound block.note_block.bass ambient @s ^0 ^1139200 ^ 100000 0.7937
execute at @s run playsound block.note_block.basedrum ambient @s ^0 ^928000 ^ 100000 1
execute at @s run playsound block.note_block.snare ambient @s ^0 ^960000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1427200 ^ 100000 1

