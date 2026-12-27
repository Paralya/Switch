
#> switch:welcome/journey/world/352
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/352_354
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2062.64,128.13,2081.26],Rotation:[-95.42f,10.85f],OnGround:0b}
tp 5317c4-0-0-3-0 2073.519 124.249 2080.823 -85.46 21.422
tp 5317c4-0-0-3-1 2071.773 123.0 2079.703 -90.104 20.251
execute as 5317c4-0-0-3-1 at @s run particle block{block_state:"minecraft:spruce_planks"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-3-1 at @s run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-3-2 2070.727 124.249 2081.464 -89.467 18.849
tp 5317c4-0-0-3-3 2069.011 124.024 2080.484 -85.553 16.701
tp 5317c4-0-0-3-4 2068.01 124.001 2081.053 -91.364 14.031

