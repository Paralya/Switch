
#> switch:welcome/journey/world/166
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/166_168
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2041.92,78.9,-5932.56],Rotation:[186.02f,13.0f],OnGround:1b}
tp 5317c4-0-0-1-0 2041.679 76.753 -5937.274 -61.245 30.035
execute as 5317c4-0-0-1-0 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-0 at @s run particle block{block_state:"minecraft:snow_block"} 2044.5 75.5 -5935.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-0 at @s run execute positioned 2044.0 75.0 -5936.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute as 5317c4-0-0-1-0 at @s run playsound minecraft:block.snow.break ambient @a[distance=..64] 2044.5 75.5 -5935.5 4 0.8
tp 5317c4-0-0-1-1 2043.558 76.0 -5935.582 -231.266 36.135
tp 5317c4-0-0-1-2 2049.544 76.0 -5951.523 -130.999 24.449
execute as 5317c4-0-0-1-2 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-1-3 2053.15 77.166 -5952.385 60.764 14.69
tp 5317c4-0-0-1-4 2038.06 76.0 -5966.7 96.015 20.404
tp 5317c4-0-0-1-5 2035.593 76.0 -5967.536 -75.394 -5.047
execute at @s run playsound block.note_block.harp ambient @s ^-53333 ^150849 ^ 100000 1.7818
execute at @s run playsound block.note_block.harp ambient @s ^70399 ^1053651 ^ 100000 0.8909
execute at @s run playsound block.note_block.bass ambient @s ^0 ^1024000 ^ 100000 0.8909
execute at @s run playsound block.note_block.basedrum ambient @s ^0 ^928000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1216000 ^ 100000 1

