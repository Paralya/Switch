
#> switch:welcome/journey/world/156
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/154_157
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2039.11,79.19,-5933.36],Rotation:[204.07f,13.52f],OnGround:0b}
tp 5317c4-0-0-1-0 2040.173 77.252 -5937.358 -113.086 46.397
tp 5317c4-0-0-1-1 2042.391 77.166 -5936.152 -296.774 46.856
execute as 5317c4-0-0-1-1 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-1 at @s run particle block{block_state:"minecraft:snow_block"} 2040.5 75.5 -5935.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-1 at @s run execute positioned 2040.0 75.0 -5936.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute as 5317c4-0-0-1-1 at @s run playsound minecraft:block.snow.break ambient @a[distance=..64] 2040.5 75.5 -5935.5 4 0.8
tp 5317c4-0-0-1-2 2048.352 77.252 -5949.497 -145.935 15.696
tp 5317c4-0-0-1-3 2051.171 76.0 -5952.456 42.617 -2.062
execute as 5317c4-0-0-1-3 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-1-4 2039.906 77.001 -5965.501 97.052 -5.914
tp 5317c4-0-0-1-5 2036.136 76.0 -5965.638 -56.926 34.724
execute as 5317c4-0-0-1-5 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute as 5317c4-0-0-1-5 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-5 at @s run particle block{block_state:"minecraft:snow_block"} 2038.5 75.5 -5963.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-5 at @s run summon block_display 2038.0 76.0 -5964.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute at @s run playsound block.note_block.harp ambient @s ^-119466 ^431777 ^ 100000 1.5874
execute at @s run playsound block.note_block.harp ambient @s ^271807 ^1132643 ^ 100000 0.6674
execute at @s run playsound block.note_block.bass ambient @s ^0 ^1139200 ^ 100000 0.5297
execute at @s run playsound block.note_block.basedrum ambient @s ^0 ^928000 ^ 100000 1
execute at @s run playsound block.note_block.snare ambient @s ^0 ^960000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1427200 ^ 100000 1

