
#> switch:welcome/journey/world/198
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/196_199
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2046.76,77.34,-5930.36],Rotation:[179.83f,25.73f],OnGround:1b}
tp 5317c4-0-0-1-0 2045.42 76.0 -5937.228 -54.583 22.872
tp 5317c4-0-0-1-1 2047.76 71.596 -5934.59 -431.751 2.279
tp 5317c4-0-0-1-2 2053.66 76.0 -5953.317 -82.356 11.736
execute as 5317c4-0-0-1-2 at @s run particle block{block_state:"minecraft:snow_block"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-1-2 at @s run playsound minecraft:block.snow.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-1-3 2057.61 77.249 -5952.661 93.105 -2.336
tp 5317c4-0-0-1-4 2042.746 76.797 -5968.033 78.308 32.009
tp 5317c4-0-0-1-5 2041.518 77.166 -5968.502 -100.308 -20.869
execute at @s run playsound block.note_block.harp ambient @s ^-199446 ^1180064 ^ 100000 1.3348
execute at @s run playsound block.note_block.harp ambient @s ^-243708 ^1441950 ^ 100000 1.3348
execute at @s run playsound block.note_block.harp ambient @s ^155307 ^1154400 ^ 100000 0.7937
execute at @s run playsound block.note_block.snare ambient @s ^0 ^960000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1427200 ^ 100000 1

