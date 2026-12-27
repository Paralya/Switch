
#> switch:welcome/journey/world/148
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/147_149
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2036.7,79.0,-5934.0],Rotation:[228.0f,18.0f],OnGround:0b}
tp 5317c4-0-0-1-0 2038.876 76.0 -5936.104 -93.477 23.02
tp 5317c4-0-0-1-1 2042.028 76.0 -5936.881 -287.961 23.761
execute as 5317c4-0-0-1-1 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-1 at @s run particle block{block_state:"minecraft:snow_block"} 2038.5 75.5 -5935.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-1 at @s run execute positioned 2038.0 75.0 -5936.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute as 5317c4-0-0-1-1 at @s run playsound minecraft:block.snow.break ambient @a[distance=..64] 2038.5 75.5 -5935.5 4 0.8
tp 5317c4-0-0-1-2 2046.543 76.0 -5949.007 -145.736 -3.399
tp 5317c4-0-0-1-3 2049.368 76.0 -5952.364 40.539 13.864
tp 5317c4-0-0-1-4 2042.147 76.0 -5965.383 95.708 33.118
execute as 5317c4-0-0-1-4 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-1-4 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-4 at @s run particle block{block_state:"minecraft:snow_block"} 2039.5 75.5 -5965.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-4 at @s run summon block_display 2039.0 76.0 -5966.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-5 2037.455 77.166 -5965.483 -83.835 -5.93

