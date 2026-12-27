
#> switch:welcome/journey/world/326
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/325_327
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10033.55,115.19,-9954.4],Rotation:[-110.8f,4.79f],OnGround:1b}
tp 5317c4-0-0-2-0 10030.508 132.0 -9974.588 -17.127 43.389
tp 5317c4-0-0-2-1 10028.518 132.0 -9974.779 -25.537 27.773
tp 5317c4-0-0-2-2 10041.243 132.0 -9975.525 12.976 43.126
tp 5317c4-0-0-2-3 10036.251 114.0 -9956.509 333.056 14.463
tp 5317c4-0-0-2-4 10038.459 114.0 -9955.072 125.443 65.065
execute as 5317c4-0-0-2-4 at @s run particle block{block_state:"minecraft:yellow_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-2-4 at @s run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute as 5317c4-0-0-2-4 at @s run particle block{block_state:"minecraft:blue_ice"} ~ ~ ~ 0 0 0 0.15 140 force @a[distance=..64]
execute as 5317c4-0-0-2-4 at @s run playsound minecraft:entity.player.big_fall ambient @a[distance=..64] ~ ~ ~ 0.7
execute as 5317c4-0-0-2-4 at @s run playsound minecraft:block.glass.fall ambient @a[distance=..64] ~ ~ ~ 0.8 0.75
execute as 5317c4-0-0-2-4 at @s run damage @s 1
tp 5317c4-0-0-2-5 10039.062 114.0 -9953.953 -226.315 10.877
execute as 5317c4-0-0-2-5 at @s run data modify entity @s pose set value "crouching"
tp 5317c4-0-0-2-6 10037.826 130.0 -9957.701 42.907 81.156
tp 5317c4-0-0-2-7 10031.186 126.0 -9958.68 91.455 9.736
execute as 5317c4-0-0-2-7 at @s run particle block{block_state:"minecraft:light_blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-2-7 at @s run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-2-8 10045.278 122.0 -9958.439 -92.189 10.397
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0

