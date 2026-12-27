
#> switch:welcome/journey/world/320
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/319_321
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10033.18,115.62,-9954.4],Rotation:[-111.95f,8.27f],OnGround:0b}
tp 5317c4-0-0-2-0 10030.732 132.0 -9974.482 -13.719 37.612
tp 5317c4-0-0-2-1 10028.642 132.0 -9974.816 -24.589 12.119
tp 5317c4-0-0-2-2 10041.495 132.0 -9975.465 13.997 35.114
tp 5317c4-0-0-2-3 10036.239 114.0 -9955.85 188.27 56.306
tp 5317c4-0-0-2-4 10038.605 122.203 -9953.99 120.492 75.371
tp 5317c4-0-0-2-5 10037.882 114.0 -9954.043 -88.676 7.386
execute as 5317c4-0-0-2-5 at @s run particle block{block_state:"minecraft:orange_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-6 10037.736 130.0 -9957.701 30.96 76.662
tp 5317c4-0-0-2-7 10032.993 126.0 -9958.622 91.117 9.611
execute as 5317c4-0-0-2-7 at @s run particle block{block_state:"minecraft:light_blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-2-7 at @s run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-2-8 10043.595 122.0 -9958.436 -89.075 10.013
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute at @s run playsound block.note_block.harp ambient @s ^-237842 ^1407242 ^ 100000 1.3348
execute at @s run playsound block.note_block.harp ambient @s ^387236 ^982438 ^ 100000 0.5297
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1216000 ^ 100000 1

