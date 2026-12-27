
#> switch:welcome/journey/world/328
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/328_330
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10033.63,115.17,-9954.41],Rotation:[-110.39f,4.43f],OnGround:0b}
tp 5317c4-0-0-2-0 10030.506 132.0 -9974.59 -17.033 43.702
tp 5317c4-0-0-2-1 10028.518 132.0 -9974.779 -25.726 34.165
tp 5317c4-0-0-2-2 10041.159 132.0 -9975.545 13.04 43.176
tp 5317c4-0-0-2-3 10036.254 114.0 -9956.651 329.36 12.816
tp 5317c4-0-0-2-4 10038.407 114.0 -9955.423 123.651 40.277
tp 5317c4-0-0-2-5 10039.316 114.0 -9953.934 -226.527 9.058
execute as 5317c4-0-0-2-5 at @s run data modify entity @s pose set value "standing"
tp 5317c4-0-0-2-6 10037.824 130.0 -9957.701 51.114 82.142
tp 5317c4-0-0-2-7 10030.623 126.0 -9958.697 91.745 10.075
execute as 5317c4-0-0-2-7 at @s run particle block{block_state:"minecraft:light_blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-8 10045.839 122.0 -9958.464 -93.838 10.547
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute at @s run playsound block.note_block.harp ambient @s ^-425601 ^1203778 ^ 100000 1.7818

