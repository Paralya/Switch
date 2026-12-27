
#> switch:welcome/journey/world/292
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/289_292
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10034.0,135.6,-9956.1],Rotation:[-140.0f,2.0f],OnGround:0b}
tp 5317c4-0-0-2-0 10036.336 133.001 -9974.824 -3.38 -4.447
tp 5317c4-0-0-2-1 10033.491 132.0 -9974.656 -23.618 -4.524
tp 5317c4-0-0-2-2 10042.564 132.42 -9975.175 17.309 -5.969
tp 5317c4-0-0-2-3 10036.775 135.021 -9958.461 86.761 12.084
tp 5317c4-0-0-2-4 10039.32 134.0 -9959.501 87.893 8.478
execute as 5317c4-0-0-2-4 at @s run particle block{block_state:"minecraft:yellow_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-5 10030.516 114.0 -9954.487 -87.285 8.663
execute as 5317c4-0-0-2-5 at @s run particle block{block_state:"minecraft:orange_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-6 10036.52 130.0 -9959.068 -86.24 9.208
execute as 5317c4-0-0-2-6 at @s run particle block{block_state:"minecraft:green_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-7 10039.461 127.166 -9958.696 93.066 10.079
tp 5317c4-0-0-2-8 10035.736 122.0 -9958.344 -91.149 9.018
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute at @s run playsound block.note_block.harp ambient @s ^-142715 ^1420047 ^ 100000 1.1892
execute at @s run playsound block.note_block.harp ambient @s ^387236 ^982438 ^ 100000 0.5297
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1216000 ^ 100000 1

