
#> switch:welcome/journey/world/159
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/158_161
#

tp 5317c4-0-0-1-0 2040.528 76.797 -5937.789 -94.437 42.849
execute as 5317c4-0-0-1-0 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-0 at @s run particle block{block_state:"minecraft:snow_block"} 2043.5 75.5 -5937.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-0 at @s run execute positioned 2043.0 75.0 -5938.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute as 5317c4-0-0-1-0 at @s run playsound minecraft:block.snow.break ambient @a[distance=..64] 2043.5 75.5 -5937.5 4 0.8
tp 5317c4-0-0-1-1 2042.643 77.177 -5935.9 -293.164 51.486
tp 5317c4-0-0-1-2 2048.929 76.797 -5949.908 -154.667 38.527
execute as 5317c4-0-0-1-2 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-2 at @s run particle block{block_state:"minecraft:snow_block"} 2050.5 75.5 -5952.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-2 at @s run summon block_display 2050.0 76.0 -5953.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-3 2051.832 76.0 -5952.473 45.303 -6.937
tp 5317c4-0-0-1-4 2039.134 77.252 -5965.807 94.614 -4.047
tp 5317c4-0-0-1-5 2035.758 76.0 -5966.12 -57.986 27.092
execute at @s run playsound block.note_block.harp ambient @s ^-5337 ^159911 ^ 100000 1.0595
execute at @s run playsound block.note_block.harp ambient @s ^-380586 ^1375520 ^ 100000 1.5874
execute at @s run playsound block.note_block.harp ambient @s ^387236 ^982438 ^ 100000 0.5297
execute at @s run playsound block.note_block.bass ambient @s ^0 ^1024000 ^ 100000 1.0595
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1216000 ^ 100000 1

