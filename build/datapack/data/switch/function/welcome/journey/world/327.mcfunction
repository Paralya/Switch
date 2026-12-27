
#> switch:welcome/journey/world/327
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/325_327
#

tp 5317c4-0-0-2-0 10030.506 132.0 -9974.59 -17.11 43.572
tp 5317c4-0-0-2-1 10028.518 132.0 -9974.779 -25.632 30.976
tp 5317c4-0-0-2-2 10041.201 132.0 -9975.535 13.077 43.067
tp 5317c4-0-0-2-3 10036.253 114.0 -9956.584 333.056 14.463
execute as 5317c4-0-0-2-3 at @s run data modify entity @s pose set value "standing"
tp 5317c4-0-0-2-4 10038.432 114.0 -9955.257 125.072 59.91
tp 5317c4-0-0-2-5 10039.195 114.0 -9953.943 -226.315 10.877
tp 5317c4-0-0-2-6 10037.828 130.0 -9957.701 47.011 80.968
tp 5317c4-0-0-2-7 10030.904 126.0 -9958.688 91.551 9.904
execute as 5317c4-0-0-2-7 at @s run particle block{block_state:"minecraft:light_blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-8 10045.559 122.0 -9958.45 -92.779 10.45
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute at @s run playsound block.note_block.harp ambient @s ^-31999 ^156768 ^ 100000 1.4142
execute at @s run playsound block.note_block.harp ambient @s ^-285432 ^1398366 ^ 100000 1.4142
execute at @s run playsound block.note_block.harp ambient @s ^70399 ^1053651 ^ 100000 0.8909
execute at @s run playsound block.note_block.bass ambient @s ^0 ^1024000 ^ 100000 1.4142
execute at @s run playsound block.note_block.snare ambient @s ^0 ^960000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1216000 ^ 100000 1

