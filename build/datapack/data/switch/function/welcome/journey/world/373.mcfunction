
#> switch:welcome/journey/world/373
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/371_373
#

tp 5317c4-0-0-3-0 2080.076 123.42 2081.068 -91.423 9.08
tp 5317c4-0-0-3-1 2079.198 123.524 2079.633 -89.991 5.712
tp 5317c4-0-0-3-2 2077.717 122.5 2081.521 -92.483 43.66
execute as 5317c4-0-0-3-2 at @s run particle block{block_state:"minecraft:spruce_planks"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-3-2 at @s run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-3-3 2076.347 124.249 2080.776 -86.153 15.213
tp 5317c4-0-0-3-4 2075.043 122.676 2080.898 -89.445 26.439
execute at @s run playsound block.note_block.harp ambient @s ^93867 ^697714 ^ 100000 0.7937

