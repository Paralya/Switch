
#> switch:welcome/journey/world/172
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/169_172
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2043.27,78.61,-5932.05],Rotation:[180.65f,11.74f],OnGround:0b}
tp 5317c4-0-0-1-0 2042.533 77.024 -5936.001 -36.446 49.753
execute as 5317c4-0-0-1-0 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-0 at @s run particle block{block_state:"minecraft:snow_block"} 2043.5 75.5 -5934.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-0 at @s run execute positioned 2043.0 75.0 -5935.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute as 5317c4-0-0-1-0 at @s run playsound minecraft:block.snow.break ambient @a[distance=..64] 2043.5 75.5 -5934.5 4 0.8
tp 5317c4-0-0-1-1 2044.367 77.249 -5935.071 -257.654 40.732
execute as 5317c4-0-0-1-1 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-1 at @s run particle block{block_state:"minecraft:snow_block"} 2041.5 75.5 -5935.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-1 at @s run execute positioned 2041.0 75.0 -5936.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute as 5317c4-0-0-1-1 at @s run playsound minecraft:block.snow.break ambient @a[distance=..64] 2041.5 75.5 -5935.5 4 0.8
tp 5317c4-0-0-1-2 2049.062 77.249 -5952.419 -98.864 -1.315
tp 5317c4-0-0-1-3 2054.119 76.495 -5952.238 82.415 24.247
tp 5317c4-0-0-1-4 2038.836 76.753 -5967.484 102.002 13.229
tp 5317c4-0-0-1-5 2035.176 76.0 -5968.736 -66.74 30.512
execute as 5317c4-0-0-1-5 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-5 at @s run particle block{block_state:"minecraft:snow_block"} 2037.5 75.5 -5967.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-5 at @s run summon block_display 2037.0 76.0 -5968.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}

