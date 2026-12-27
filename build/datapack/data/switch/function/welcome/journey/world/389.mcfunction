
#> switch:welcome/journey/world/389
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/386_389
#

tp 5317c4-0-0-3-0 2084.568 124.249 2080.801 -97.763 11.484
tp 5317c4-0-0-3-1 2082.682 123.0 2079.519 -91.795 5.365
execute as 5317c4-0-0-3-1 at @s run particle block{block_state:"minecraft:spruce_planks"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-3-1 at @s run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-3-2 2083.62 124.252 2081.379 -93.885 -4.417
tp 5317c4-0-0-3-3 2080.074 123.0 2080.863 -124.185 -11.48
tp 5317c4-0-0-3-4 2075.888 122.5 2080.889 -245.925 34.627
execute as 5317c4-0-0-3-4 at @s run item replace entity @s armor.head with stone[item_model="switch:welcome/horns_6"]

