
#> switch:welcome/journey/world/184
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/181_184
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2045.37,77.89,-5931.39],Rotation:[178.0f,3.95f],OnGround:0b}
tp 5317c4-0-0-1-0 2044.354 77.177 -5935.38 -105.292 54.236
tp 5317c4-0-0-1-1 2046.351 77.166 -5934.942 -285.707 32.813
tp 5317c4-0-0-1-2 2049.733 76.0 -5953.093 -120.546 25.539
execute as 5317c4-0-0-1-2 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-1-2 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-2 at @s run particle block{block_state:"minecraft:snow_block"} 2052.5 75.5 -5955.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-2 at @s run summon block_display 2052.0 76.0 -5956.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-3 2054.946 76.0 -5953.05 105.399 21.965
tp 5317c4-0-0-1-4 2040.71 76.0 -5968.656 109.474 30.541
tp 5317c4-0-0-1-5 2037.417 77.024 -5968.197 -69.596 34.597
execute at @s run playsound block.note_block.harp ambient @s ^-14942 ^447751 ^ 100000 1.0595
execute at @s run playsound block.note_block.harp ambient @s ^271807 ^1132643 ^ 100000 0.6674
execute at @s run playsound block.note_block.bass ambient @s ^0 ^1139200 ^ 100000 0.8909
execute at @s run playsound block.note_block.basedrum ambient @s ^0 ^928000 ^ 100000 1
execute at @s run playsound block.note_block.snare ambient @s ^0 ^960000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1427200 ^ 100000 1

