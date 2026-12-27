
#> switch:welcome/journey/world/324
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/322_324
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10033.45,115.23,-9954.4],Rotation:[-111.21f,5.36f],OnGround:0b}
tp 5317c4-0-0-2-0 10030.523 132.0 -9974.582 -16.163 42.434
tp 5317c4-0-0-2-1 10028.524 132.0 -9974.781 -25.416 22.223
tp 5317c4-0-0-2-2 10041.328 132.0 -9975.506 13.251 42.916
tp 5317c4-0-0-2-3 10036.248 114.0 -9956.334 302.668 24.731
execute as 5317c4-0-0-2-3 at @s run data modify entity @s pose set value "crouching"
tp 5317c4-0-0-2-4 10038.518 116.733 -9954.673 124.869 67.412
tp 5317c4-0-0-2-5 10038.748 114.0 -9953.977 -197.428 13.055
tp 5317c4-0-0-2-6 10037.811 130.0 -9957.701 40.844 80.558
tp 5317c4-0-0-2-7 10031.755 126.0 -9958.66 92.653 9.424
execute as 5317c4-0-0-2-7 at @s run particle block{block_state:"minecraft:light_blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-8 10044.717 122.0 -9958.426 -91.466 10.379
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute at @s run playsound block.note_block.harp ambient @s ^-319146 ^1153463 ^ 100000 1.5874
execute at @s run playsound block.note_block.harp ambient @s ^232966 ^1141265 ^ 100000 0.7071
execute at @s run playsound block.note_block.bass ambient @s ^0 ^1139200 ^ 100000 0.7071
execute at @s run playsound block.note_block.basedrum ambient @s ^0 ^928000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1427200 ^ 100000 1

