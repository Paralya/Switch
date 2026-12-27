
#> switch:welcome/journey/world/191
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/188_191
#

tp 5317c4-0-0-1-0 2045.203 76.0 -5936.538 -82.362 32.19
execute as 5317c4-0-0-1-0 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute as 5317c4-0-0-1-0 at @s run swing @s mainhand whack 6
execute as 5317c4-0-0-1-0 at @s run particle block{block_state:"minecraft:snow_block"} 2047.5 75.5 -5935.5 0.25 0.25 0.25 1 48 force @a[distance=..64]
execute as 5317c4-0-0-1-0 at @s run execute positioned 2047.0 75.0 -5936.0 run kill @e[type=block_display,tag=switch.welcome.prop,distance=..0.1]
execute as 5317c4-0-0-1-0 at @s run playsound minecraft:block.snow.break ambient @a[distance=..64] 2047.5 75.5 -5935.5 4 0.8
tp 5317c4-0-0-1-1 2047.249 76.121 -5934.894 -431.587 27.582
tp 5317c4-0-0-1-2 2051.798 77.249 -5953.045 -101.461 21.463
tp 5317c4-0-0-1-3 2056.39 76.0 -5952.694 93.156 8.174
tp 5317c4-0-0-1-4 2041.805 76.753 -5968.586 80.224 30.577
tp 5317c4-0-0-1-5 2039.425 76.0 -5967.831 -104.111 26.619
execute as 5317c4-0-0-1-5 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute at @s run playsound block.note_block.harp ambient @s ^271807 ^1132643 ^ 100000 0.6674
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1427200 ^ 100000 1

