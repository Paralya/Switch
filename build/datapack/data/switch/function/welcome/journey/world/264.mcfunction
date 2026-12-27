
#> switch:welcome/journey/world/264
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/262_265
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10036.18,135.37,-9963.19],Rotation:[-26.84f,1.8f],OnGround:0b}
tp 5317c4-0-0-2-0 10037.113 133.001 -9974.741 -4.289 -3.707
tp 5317c4-0-0-2-1 10031.661 132.0 -9974.473 -26.401 -0.852
execute as 5317c4-0-0-2-1 at @s run particle block{block_state:"minecraft:white_stained_glass"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-2-1 at @s run playsound minecraft:block.glass.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-2-2 10040.39 132.0 -9975.456 36.352 5.077
tp 5317c4-0-0-2-3 10037.853 134.0 -9958.96 170.431 6.935
tp 5317c4-0-0-2-4 10042.796 135.122 -9958.988 88.19 18.549
tp 5317c4-0-0-2-5 10028.547 131.406 -9954.889 -175.7 7.033
tp 5317c4-0-0-2-6 10030.015 130.0 -9959.502 -85.987 8.924
execute as 5317c4-0-0-2-6 at @s run particle block{block_state:"minecraft:green_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-2-6 at @s run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-2-7 10048.349 127.166 -9958.674 88.599 11.688
tp 5317c4-0-0-2-8 10027.395 122.0 -9958.467 -88.476 7.483
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute at @s run playsound block.note_block.harp ambient @s ^316804 ^1007359 ^ 100000 0.5946
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1216000 ^ 100000 1

