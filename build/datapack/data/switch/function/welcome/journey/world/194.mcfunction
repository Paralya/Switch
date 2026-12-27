
#> switch:welcome/journey/world/194
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/192_195
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2046.49,77.43,-5930.74],Rotation:[178.86f,13.23f],OnGround:1b}
tp 5317c4-0-0-1-0 2045.382 76.0 -5937.098 -75.988 30.292
tp 5317c4-0-0-1-1 2047.7 74.58 -5934.784 -432.289 12.874
tp 5317c4-0-0-1-2 2052.612 77.024 -5953.107 -88.341 20.142
tp 5317c4-0-0-1-3 2057.034 76.42 -5952.65 92.114 1.609
tp 5317c4-0-0-1-4 2042.174 77.249 -5968.349 76.066 16.961
tp 5317c4-0-0-1-5 2040.249 76.0 -5968.058 -111.753 10.98
execute as 5317c4-0-0-1-5 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute as 5317c4-0-0-1-5 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute at @s run playsound block.note_block.harp ambient @s ^-58664 ^148857 ^ 100000 1.8877
execute at @s run playsound block.note_block.harp ambient @s ^35183 ^1055414 ^ 100000 0.9439
execute at @s run playsound block.note_block.bass ambient @s ^0 ^1024000 ^ 100000 0.7937
execute at @s run playsound block.note_block.basedrum ambient @s ^0 ^928000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1216000 ^ 100000 1

