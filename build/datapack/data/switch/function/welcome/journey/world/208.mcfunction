
#> switch:welcome/journey/world/208
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/207_209
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2046.7,77.21,-5932.41],Rotation:[165.51f,10.1f],OnGround:0b}
tp 5317c4-0-0-1-0 2045.541 76.0 -5937.112 -44.733 45.887
execute as 5317c4-0-0-1-0 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-1-2 2056.209 76.495 -5954.033 -70.812 18.182
tp 5317c4-0-0-1-3 2059.041 76.0 -5953.632 108.422 28.228
execute as 5317c4-0-0-1-3 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-3 at @s run particle block{block_state:"minecraft:snow_block"} 2056.5 75.5 -5954.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-3 at @s run summon block_display 2056.0 76.0 -5955.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-4 2044.452 77.252 -5968.107 112.36 56.81
tp 5317c4-0-0-1-5 2044.276 76.0 -5968.695 -37.605 43.69
execute as 5317c4-0-0-1-5 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute at @s run playsound block.note_block.harp ambient @s ^-237842 ^1407242 ^ 100000 1.3348
execute at @s run playsound block.note_block.harp ambient @s ^35183 ^1055414 ^ 100000 0.9439
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1216000 ^ 100000 1

