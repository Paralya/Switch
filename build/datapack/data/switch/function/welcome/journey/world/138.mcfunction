
#> switch:welcome/journey/world/138
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/135_138
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2034.2,78.5,-5934.6],Rotation:[238.0f,6.0f],OnGround:1b}
tp 5317c4-0-0-1-0 2035.919 77.252 -5936.636 -80.843 29.517
tp 5317c4-0-0-1-1 2040.712 76.0 -5936.846 -266.137 -5.424
tp 5317c4-0-0-1-2 2045.647 76.495 -5949.546 -144.331 49.464
execute as 5317c4-0-0-1-2 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-2 at @s run particle block{block_state:"minecraft:snow_block"} 2046.5 75.5 -5951.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-2 at @s run summon block_display 2046.0 76.0 -5952.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-3 2047.778 77.001 -5952.51 29.674 23.841
tp 5317c4-0-0-1-4 2043.651 77.001 -5964.056 121.381 14.36
tp 5317c4-0-0-1-5 2039.287 76.0 -5965.87 -57.583 10.322
execute at @s run playsound block.note_block.harp ambient @s ^-42667 ^154206 ^ 100000 1.5874
execute at @s run playsound block.note_block.harp ambient @s ^140800 ^1046571 ^ 100000 0.7937
execute at @s run playsound block.note_block.bass ambient @s ^0 ^1024000 ^ 100000 0.5297
execute at @s run playsound block.note_block.basedrum ambient @s ^0 ^928000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1216000 ^ 100000 1

