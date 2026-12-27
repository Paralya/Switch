
#> switch:welcome/journey/world/285
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/285_288
#

tp 5317c4-0-0-2-0 10037.319 132.0 -9974.836 3.335 -8.253
tp 5317c4-0-0-2-1 10033.494 132.495 -9974.663 -16.737 -1.88
tp 5317c4-0-0-2-2 10042.644 132.121 -9975.147 15.024 -2.727
tp 5317c4-0-0-2-3 10038.199 134.0 -9958.931 172.665 8.037
execute as 5317c4-0-0-2-3 at @s run data modify entity @s pose set value "standing"
tp 5317c4-0-0-2-4 10040.756 134.0 -9959.137 180.861 7.206
tp 5317c4-0-0-2-5 10029.185 114.0 -9954.396 -89.228 9.875
execute as 5317c4-0-0-2-5 at @s run particle block{block_state:"minecraft:orange_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-6 10034.558 130.0 -9959.155 -88.031 8.688
execute as 5317c4-0-0-2-6 at @s run particle block{block_state:"minecraft:green_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-2-7 10041.929 126.797 -9958.612 92.453 11.054
tp 5317c4-0-0-2-8 10033.542 122.0 -9958.307 -91.716 9.682
execute as 5317c4-0-0-2-8 at @s run particle block{block_state:"minecraft:blue_concrete"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-2-8 at @s run playsound minecraft:block.stone.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute at @s run playsound block.note_block.harp ambient @s ^-31999 ^156768 ^ 100000 1.4142
execute at @s run playsound block.note_block.harp ambient @s ^140800 ^1046571 ^ 100000 0.7937
execute at @s run playsound block.note_block.snare ambient @s ^0 ^960000 ^ 100000 1
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1216000 ^ 100000 1

