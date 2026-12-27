
#> switch:welcome/journey/world/254
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/251_254
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10033.87,134.32,-9976.71],Rotation:[-9.11f,-1.77f],OnGround:1b}
tp 5317c4-0-0-2-0 10035.968 132.797 -9974.62 -2.371 -3.959
tp 5317c4-0-0-2-1 10030.096 132.753 -9974.492 -93.24 8.996
tp 5317c4-0-0-2-2 10040.346 132.797 -9975.374 42.496 8.303
tp 5317c4-0-0-2-3 10039.557 134.0 -9958.814 90.883 8.115
execute as 5317c4-0-0-2-3 at @s run particle block{block_state:"minecraft:yellow_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-4 10045.963 134.0 -9959.168 88.057 10.235
execute as 5317c4-0-0-2-4 at @s run particle block{block_state:"minecraft:yellow_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-2-4 at @s run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-2-5 10028.513 137.536 -9956.412 -174.088 21.366
tp 5317c4-0-0-2-6 10027.057 130.753 -9959.643 -87.674 8.763
tp 5317c4-0-0-2-7 10051.368 126.0 -9958.779 89.233 8.932
execute as 5317c4-0-0-2-7 at @s run particle block{block_state:"minecraft:light_blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-8 10024.59 122.0 -9958.538 -88.143 8.941
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-2-8 at @s run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute at @s run playsound block.note_block.harp ambient @s ^232966 ^1141265 ^ 100000 0.7071
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1427200 ^ 100000 1

