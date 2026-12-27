
#> switch:welcome/journey/world/182
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/181_184
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2045.06,78.03,-5931.44],Rotation:[178.0f,5.35f],OnGround:1b}
tp 5317c4-0-0-1-0 2044.133 77.249 -5935.208 -101.4 52.917
execute as 5317c4-0-0-1-0 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-0 at @s run particle block{block_state:"minecraft:snow_block"} 2046.5 75.5 -5935.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-0 at @s run execute positioned 2046.0 75.0 -5936.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute as 5317c4-0-0-1-0 at @s run playsound minecraft:block.snow.break ambient @a[distance=..64] 2046.5 75.5 -5935.5 4 0.8
tp 5317c4-0-0-1-1 2046.059 76.753 -5934.928 -280.345 31.808
tp 5317c4-0-0-1-2 2049.234 76.0 -5953.256 -112.129 31.98
execute as 5317c4-0-0-1-2 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-1-3 2054.576 76.0 -5953.141 100.43 21.98
tp 5317c4-0-0-1-4 2040.253 76.0 -5968.408 108.634 33.462
execute as 5317c4-0-0-1-4 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute as 5317c4-0-0-1-4 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-4 at @s run particle block{block_state:"minecraft:snow_block"} 2036.5 75.5 -5969.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-4 at @s run summon block_display 2036.0 76.0 -5970.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-5 2036.919 77.252 -5968.389 -69.436 30.533

