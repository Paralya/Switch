
#> switch:welcome/journey/world/296
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/293_296
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10033.6,135.5,-9955.4],Rotation:[-108.0f,5.0f],OnGround:0b}
tp 5317c4-0-0-2-0 10035.722 133.177 -9974.797 -4.218 -4.012
tp 5317c4-0-0-2-1 10033.264 132.0 -9974.563 -21.593 -5.631
execute as 5317c4-0-0-2-1 at @s run playsound minecraft:block.glass.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-2-2 10042.457 133.249 -9975.208 18.201 -5.016
tp 5317c4-0-0-2-3 10036.612 134.329 -9955.458 111.951 11.366
tp 5317c4-0-0-2-4 10037.999 134.753 -9959.443 86.76 9.847
tp 5317c4-0-0-2-5 10031.445 114.0 -9954.492 -87.431 8.902
execute as 5317c4-0-0-2-5 at @s run particle block{block_state:"minecraft:orange_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-6 10037.64 130.0 -9958.999 -86.663 9.339
execute as 5317c4-0-0-2-6 at @s run particle block{block_state:"minecraft:green_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-7 10039.237 127.024 -9958.703 93.164 10.675
tp 5317c4-0-0-2-8 10036.861 122.0 -9958.371 -91.567 7.897
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute at @s run playsound block.note_block.harp ambient @s ^-239353 ^1172621 ^ 100000 1.4142
execute at @s run playsound block.note_block.harp ambient @s ^271807 ^1132643 ^ 100000 0.6674
execute at @s run playsound block.note_block.bass ambient @s ^0 ^1139200 ^ 100000 0.6674
execute at @s run playsound block.note_block.basedrum ambient @s ^0 ^928000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1427200 ^ 100000 1

