
#> switch:welcome/journey/world/381
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/378_381
#

tp 5317c4-0-0-3-0 2081.95 123.797 2081.02 -95.405 12.047
tp 5317c4-0-0-3-1 2080.725 124.166 2079.583 -91.731 5.538
tp 5317c4-0-0-3-2 2080.697 123.524 2081.472 -91.312 5.694
tp 5317c4-0-0-3-3 2078.909 122.5 2080.896 -88.717 16.151
execute as 5317c4-0-0-3-3 at @s run particle block{block_state:"minecraft:spruce_planks"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-3-3 at @s run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-3-4 2075.884 122.5 2080.889 -222.655 21.724
execute at @s run playsound block.chorus_flower.grow ambient @s ^0 ^0 ^ 100000 1.1

