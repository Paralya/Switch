
#> switch:welcome/journey/world/174
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/173_176
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2043.67,78.51,-5931.88],Rotation:[179.29f,10.51f],OnGround:1b}
tp 5317c4-0-0-1-0 2042.857 76.495 -5935.612 -34.268 51.834
execute as 5317c4-0-0-1-0 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-0 at @s run particle block{block_state:"minecraft:snow_block"} 2044.5 75.5 -5933.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-0 at @s run execute positioned 2044.0 75.0 -5934.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute as 5317c4-0-0-1-0 at @s run playsound minecraft:block.snow.break ambient @a[distance=..64] 2044.5 75.5 -5933.5 4 0.8
tp 5317c4-0-0-1-1 2044.642 77.177 -5935.034 -261.611 42.228
tp 5317c4-0-0-1-2 2048.937 77.177 -5952.718 -95.789 1.984
tp 5317c4-0-0-1-3 2054.366 76.0 -5952.294 78.519 30.1
execute as 5317c4-0-0-1-3 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute as 5317c4-0-0-1-3 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-3 at @s run particle block{block_state:"minecraft:snow_block"} 2051.5 75.5 -5951.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-3 at @s run summon block_display 2051.0 76.0 -5952.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-4 2039.078 77.166 -5967.654 104.214 19.695
tp 5317c4-0-0-1-5 2035.055 76.0 -5969.052 -64.001 34.092

