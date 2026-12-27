
#> switch:welcome/journey/world/347
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/344_347
#

tp 5317c4-0-0-3-0 2071.674 123.0 2080.672 -84.386 17.491
execute as 5317c4-0-0-3-0 at @s run particle block{block_state:"minecraft:spruce_planks"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-3-0 at @s run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-3-1 2070.357 124.177 2079.735 -91.201 21.162
tp 5317c4-0-0-3-2 2068.876 123.0 2081.429 -88.405 14.732
execute as 5317c4-0-0-3-2 at @s run particle block{block_state:"minecraft:spruce_planks"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-3-2 at @s run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-3-3 2067.531 124.001 2080.374 -85.428 11.789
tp 5317c4-0-0-3-4 2066.276 123.676 2081.086 -91.667 15.975
execute as @s at @s run playsound block.wooden_trapdoor.open ambient @s ~ ~ ~ 1 1

