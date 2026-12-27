
#> switch:welcome/journey/world/268
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/266_269
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[10035.4,135.6,-9958.2],Rotation:[-80.0f,7.0f],OnGround:0b}
tp 5317c4-0-0-2-0 10037.378 133.177 -9974.777 -2.214 -0.993
tp 5317c4-0-0-2-1 10032.109 132.0 -9974.378 -23.439 -3.919
execute as 5317c4-0-0-2-1 at @s run particle block{block_state:"minecraft:white_stained_glass"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-2 10040.698 132.0 -9975.513 32.193 5.176
tp 5317c4-0-0-2-3 10037.41 134.0 -9958.924 175.697 5.844
tp 5317c4-0-0-2-4 10041.649 134.055 -9958.93 90.141 19.694
tp 5317c4-0-0-2-5 10028.554 127.193 -9954.583 -249.126 86.485
tp 5317c4-0-0-2-6 10031.5 131.166 -9959.408 -86.272 10.523
tp 5317c4-0-0-2-7 10047.204 126.736 -9958.632 88.777 10.667
tp 5317c4-0-0-2-8 10028.517 122.0 -9958.43 -87.327 8.065
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute at @s run playsound block.note_block.harp ambient @s ^-199446 ^1180064 ^ 100000 1.3348
execute at @s run playsound block.note_block.harp ambient @s ^232966 ^1141265 ^ 100000 0.7071
execute at @s run playsound block.note_block.bass ambient @s ^0 ^1139200 ^ 100000 0.5946
execute at @s run playsound block.note_block.basedrum ambient @s ^0 ^928000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1427200 ^ 100000 1

