
#> switch:welcome/journey/world/383
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/382_385
#

tp 5317c4-0-0-3-0 2082.456 123.121 2080.996 -96.554 10.48
tp 5317c4-0-0-3-1 2081.191 124.252 2079.569 -91.685 7.657
tp 5317c4-0-0-3-2 2081.335 123.0 2081.459 -92.379 2.904
execute as 5317c4-0-0-3-2 at @s run particle block{block_state:"minecraft:spruce_planks"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-3-2 at @s run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-3-3 2079.666 122.5 2080.885 -100.783 2.377
execute as 5317c4-0-0-3-3 at @s run particle block{block_state:"minecraft:spruce_planks"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-3-3 at @s run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-3-4 2075.888 122.5 2080.889 -242.851 11.228
execute at @s run playsound block.note_block.harp ambient @s ^144002 ^457890 ^ 100000 0.5946
execute at @s run playsound block.note_block.hat ambient @s ^0 ^1216000 ^ 100000 1

