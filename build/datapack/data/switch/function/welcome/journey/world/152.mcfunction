
#> switch:welcome/journey/world/152
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/150_153
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2037.88,79.11,-5933.7],Rotation:[217.55f,16.24f],OnGround:0b}
tp 5317c4-0-0-1-0 2039.547 76.753 -5936.639 -112.062 23.137
tp 5317c4-0-0-1-1 2042.138 76.0 -5936.654 -296.445 28.02
execute as 5317c4-0-0-1-1 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute as 5317c4-0-0-1-1 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-1 at @s run particle block{block_state:"minecraft:snow_block"} 2039.5 75.5 -5935.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-1 at @s run execute positioned 2039.0 75.0 -5936.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute as 5317c4-0-0-1-1 at @s run playsound minecraft:block.snow.break ambient @a[distance=..64] 2039.5 75.5 -5935.5 4 0.8
tp 5317c4-0-0-1-2 2047.506 76.753 -5949.117 -145.101 4.759
tp 5317c4-0-0-1-3 2050.288 76.0 -5952.41 41.553 8.439
tp 5317c4-0-0-1-4 2041.16 76.0 -5965.145 110.507 23.981
execute as 5317c4-0-0-1-4 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-1-4 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-1-5 2036.821 77.024 -5965.515 -64.921 46.746
execute as 5317c4-0-0-1-5 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-5 at @s run particle block{block_state:"minecraft:snow_block"} 2039.5 75.5 -5964.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-5 at @s run summon block_display 2039.0 76.0 -5965.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute at @s run playsound block.note_block.harp ambient @s ^140800 ^1046571 ^ 100000 0.7937
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1216000 ^ 100000 1

