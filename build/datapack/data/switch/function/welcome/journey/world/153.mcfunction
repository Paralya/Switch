
#> switch:welcome/journey/world/153
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/150_153
#

tp 5317c4-0-0-1-0 2039.713 77.001 -5936.813 -112.168 25.567
tp 5317c4-0-0-1-1 2042.219 76.42 -5936.492 -297.863 29.3
execute as 5317c4-0-0-1-1 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-1 at @s run particle block{block_state:"minecraft:snow_block"} 2039.5 75.5 -5934.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-1 at @s run execute positioned 2039.0 75.0 -5935.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute as 5317c4-0-0-1-1 at @s run playsound minecraft:block.snow.break ambient @a[distance=..64] 2039.5 75.5 -5934.5 4 0.8
tp 5317c4-0-0-1-2 2047.725 77.001 -5949.192 -144.973 10.573
tp 5317c4-0-0-1-3 2050.509 76.0 -5952.423 41.579 5.946
tp 5317c4-0-0-1-4 2040.9 76.0 -5965.204 110.507 23.981
execute as 5317c4-0-0-1-4 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-1-5 2036.653 76.797 -5965.539 -63.758 50.008
execute as 5317c4-0-0-1-5 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-5 at @s run particle block{block_state:"minecraft:snow_block"} 2038.5 75.5 -5964.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-5 at @s run summon block_display 2038.0 76.0 -5965.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}

