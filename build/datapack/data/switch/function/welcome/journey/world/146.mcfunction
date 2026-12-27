
#> switch:welcome/journey/world/146
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/143_146
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2036.21,78.91,-5934.15],Rotation:[230.86f,16.75f],OnGround:1b}
tp 5317c4-0-0-1-0 2038.392 76.0 -5936.113 -92.431 26.909
execute as 5317c4-0-0-1-0 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-1-0 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-0 at @s run particle block{block_state:"minecraft:snow_block"} 2042.5 75.5 -5936.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-0 at @s run execute positioned 2042.0 75.0 -5937.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute as 5317c4-0-0-1-0 at @s run playsound minecraft:block.snow.break ambient @a[distance=..64] 2042.5 75.5 -5936.5 4 0.8
tp 5317c4-0-0-1-1 2041.998 76.0 -5936.879 -276.12 23.243
execute as 5317c4-0-0-1-1 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-1 at @s run particle block{block_state:"minecraft:snow_block"} 2038.5 75.5 -5936.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-1 at @s run execute positioned 2038.0 75.0 -5937.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute as 5317c4-0-0-1-1 at @s run playsound minecraft:block.snow.break ambient @a[distance=..64] 2038.5 75.5 -5936.5 4 0.8
tp 5317c4-0-0-1-2 2046.259 76.0 -5949.191 -148.636 -7.967
tp 5317c4-0-0-1-3 2048.939 76.121 -5952.36 37.838 23.655
tp 5317c4-0-0-1-4 2042.581 76.121 -5965.358 106.223 38.496
tp 5317c4-0-0-1-5 2037.739 76.753 -5965.491 -81.215 -6.423

