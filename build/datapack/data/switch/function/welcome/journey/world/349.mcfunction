
#> switch:welcome/journey/world/349
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/348_351
#

tp 5317c4-0-0-3-0 2072.557 123.753 2080.743 -84.014 17.372
tp 5317c4-0-0-3-1 2070.923 123.797 2079.722 -92.115 22.539
tp 5317c4-0-0-3-2 2069.762 123.753 2081.446 -89.049 15.258
tp 5317c4-0-0-3-3 2068.127 124.249 2080.419 -86.286 14.507
tp 5317c4-0-0-3-4 2066.788 123.0 2081.077 -91.832 14.201
execute as 5317c4-0-0-3-4 at @s run particle block{block_state:"minecraft:spruce_planks"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-3-4 at @s run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute as @s at @s run playsound block.wooden_trapdoor.open ambient @s ~ ~ ~ 1 1.1

