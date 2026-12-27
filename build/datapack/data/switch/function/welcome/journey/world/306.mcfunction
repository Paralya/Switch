
#> switch:welcome/journey/world/306
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/304_307
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10032.5,130.23,-9955.37],Rotation:[-98.22f,11.0f],OnGround:1b}
tp 5317c4-0-0-2-0 10033.669 132.0 -9974.636 -6.651 3.233
tp 5317c4-0-0-2-1 10031.349 132.0 -9974.064 -18.848 -8.941
tp 5317c4-0-0-2-2 10042.085 132.0 -9975.318 14.285 2.942
tp 5317c4-0-0-2-3 10036.337 127.703 -9953.512 176.63 2.746
tp 5317c4-0-0-2-4 10037.825 134.091 -9954.98 155.182 14.23
tp 5317c4-0-0-2-5 10034.026 114.0 -9954.391 -83.388 7.728
execute as 5317c4-0-0-2-5 at @s run particle block{block_state:"minecraft:orange_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-6 10037.819 130.0 -9958.254 17.131 -14.092
tp 5317c4-0-0-2-7 10037.281 126.0 -9958.683 88.117 8.652
execute as 5317c4-0-0-2-7 at @s run particle block{block_state:"minecraft:light_blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-8 10039.667 122.0 -9958.444 -90.738 8.888
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute at @s run playsound block.note_block.harp ambient @s ^-31999 ^156768 ^ 100000 1.4142
execute at @s run playsound block.note_block.harp ambient @s ^-285432 ^1398366 ^ 100000 1.4142
execute at @s run playsound block.note_block.harp ambient @s ^387236 ^982438 ^ 100000 0.5297
execute at @s run playsound block.note_block.bass ambient @s ^0 ^1024000 ^ 100000 0.7071
execute at @s run playsound block.note_block.basedrum ambient @s ^0 ^928000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1216000 ^ 100000 1

