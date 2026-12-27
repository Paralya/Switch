
#> switch:welcome/journey/world/424
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/424_427
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2075.3,124.6,2083.4],Rotation:[-137.0f,-2.0f],OnGround:0b}
tp 5317c4-0-0-3-0 2088.97 123.5 2080.02 -257.097 7.71
tp 5317c4-0-0-3-1 2085.7 123.5 2079.495 -80.728 8.954
tp 5317c4-0-0-3-2 2084.927 123.5 2081.331 -166.603 5.133
tp 5317c4-0-0-3-3 2080.079 123.0 2080.863 -103.66 0.246
tp 5317c4-0-0-3-4 2076.918 122.0 2080.066 -80.074 -4.522
execute as 5317c4-0-0-3-4 at @s run particle block{block_state:"minecraft:spruce_planks"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-3-4 at @s run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3

