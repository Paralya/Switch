
#> switch:welcome/journey/world/278
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/278_280
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10034.2,135.6,-9956.4],Rotation:[-138.0f,4.0f],OnGround:1b}
tp 5317c4-0-0-2-0 10037.612 132.0 -9974.819 2.29 -4.813
tp 5317c4-0-0-2-1 10033.087 133.001 -9974.536 -16.261 -3.142
tp 5317c4-0-0-2-2 10042.218 133.166 -9975.246 16.33 -3.025
tp 5317c4-0-0-2-3 10037.955 134.0 -9958.899 178.995 8.634
tp 5317c4-0-0-2-4 10041.082 134.0 -9959.108 183.478 8.131
tp 5317c4-0-0-2-5 10028.568 114.0 -9954.201 -167.78 74.011
execute as 5317c4-0-0-2-5 at @s run particle block{block_state:"minecraft:orange_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-2-5 at @s run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute as 5317c4-0-0-2-5 at @s run particle block{block_state:"minecraft:blue_ice"} ~ ~ ~ 0 0 0 0.15 140 force @a[distance=..64]
execute as 5317c4-0-0-2-5 at @s run playsound minecraft:entity.player.big_fall ambient @a[distance=..64] ~ ~ ~ 0.7
execute as 5317c4-0-0-2-5 at @s run playsound minecraft:block.glass.fall ambient @a[distance=..64] ~ ~ ~ 0.8 0.75
execute as 5317c4-0-0-2-5 at @s run damage @s 1
tp 5317c4-0-0-2-6 10032.624 130.0 -9959.233 -87.349 10.146
execute as 5317c4-0-0-2-6 at @s run particle block{block_state:"minecraft:green_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-7 10043.947 126.753 -9958.579 90.977 9.681
tp 5317c4-0-0-2-8 10031.541 123.166 -9958.318 -90.766 9.569
execute at @s run playsound block.note_block.harp ambient @s ^-26664 ^157763 ^ 100000 1.3348
execute at @s run playsound block.note_block.harp ambient @s ^-237842 ^1407242 ^ 100000 1.3348
execute at @s run playsound block.note_block.harp ambient @s ^387236 ^982438 ^ 100000 0.5297
execute at @s run playsound block.note_block.bass ambient @s ^0 ^1024000 ^ 100000 0.6674
execute at @s run playsound block.note_block.basedrum ambient @s ^0 ^928000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1216000 ^ 100000 1

