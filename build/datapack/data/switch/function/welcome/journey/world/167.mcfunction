
#> switch:welcome/journey/world/167
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/166_168
#

tp 5317c4-0-0-1-0 2041.836 77.001 -5937.072 -57.761 32.754
tp 5317c4-0-0-1-1 2043.726 76.0 -5935.456 -225.014 24.974
execute as 5317c4-0-0-1-1 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-1 at @s run particle block{block_state:"minecraft:snow_block"} 2041.5 75.5 -5938.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-1 at @s run execute positioned 2041.0 75.0 -5939.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute as 5317c4-0-0-1-1 at @s run playsound minecraft:block.snow.break ambient @a[distance=..64] 2041.5 75.5 -5938.5 4 0.8
tp 5317c4-0-0-1-2 2049.458 76.0 -5951.724 -130.424 22.629
execute as 5317c4-0-0-1-2 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-2 at @s run particle block{block_state:"minecraft:snow_block"} 2052.5 75.5 -5954.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-2 at @s run summon block_display 2052.0 76.0 -5955.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:9,block:0},block_state:"minecraft:snow_block",transformation:{translation:[0f,0.01f,0f],scale:[1f,0.001f,1f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
tp 5317c4-0-0-1-3 2053.308 77.249 -5952.361 63.0 18.127
tp 5317c4-0-0-1-4 2038.128 76.0 -5966.86 96.015 20.404
tp 5317c4-0-0-1-5 2035.566 76.0 -5967.737 -74.782 -1.703
execute at @s run playsound block.note_block.harp ambient @s ^-340480 ^1230566 ^ 100000 1.5874

