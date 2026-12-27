
#> switch:welcome/journey/world/586
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/583_586
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[6058.2,122.0,10059.2],Rotation:[-36.0f,9.0f],OnGround:1b}
tp 5317c4-0-0-5-0 6060.056 120.0 10061.551 -3.236 1.435
tp 5317c4-0-0-5-1 6062.112 120.0 10062.65 9.82 2.919
tp 5317c4-0-0-5-2 6059.376 120.0 10069.892 181.1 4.353
execute as 5317c4-0-0-5-2 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-3 6069.175 120.0 10060.783 80.948 4.149
execute as 5317c4-0-0-5-3 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-4 6046.0 120.0 10050.5 -91.164 3.755
tp 5317c4-0-0-5-5 6074.0 120.0 10050.5 89.757 3.138
execute at @s run playsound block.note_block.harp ambient @s ^-53333 ^150849 ^ 100000 1.7818
execute at @s run playsound block.note_block.harp ambient @s ^352034 ^995594 ^ 100000 0.5612
execute at @s run playsound block.note_block.harp ambient @s ^246418 ^1026847 ^ 100000 0.6674
execute at @s run playsound block.note_block.harp ambient @s ^70399 ^1053651 ^ 100000 0.8909
execute at @s run playsound block.note_block.bass ambient @s ^0 ^960000 ^ 100000 0.8909
execute at @s run playsound block.note_block.basedrum ambient @s ^0 ^928000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1216000 ^ 100000 1

