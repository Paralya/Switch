
#> switch:welcome/journey/world/429
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/428_430
#

tp 5317c4-0-0-3-0 2088.97 123.5 2080.02 -260.409 6.084
tp 5317c4-0-0-3-1 2085.7 124.666 2079.495 -80.74 16.136
tp 5317c4-0-0-3-2 2084.927 123.5 2081.331 -166.911 5.707
tp 5317c4-0-0-3-3 2080.079 123.0 2080.863 -131.43 0.771
tp 5317c4-0-0-3-4 2078.262 122.5 2080.194 -72.045 -2.246
execute as 5317c4-0-0-3-4 at @s run particle block{block_state:"minecraft:spruce_planks"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-3-4 at @s run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute at @s run playsound block.note_block.harp ambient @s ^-46947 ^702433 ^ 100000 1.1225
execute at @s run playsound block.note_block.bass ambient @s ^0 ^1088000 ^ 100000 0.8909
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1427200 ^ 100000 1
execute at @s run playsound block.note_block.snare ambient @s ^0 ^960000 ^ 100000 1

