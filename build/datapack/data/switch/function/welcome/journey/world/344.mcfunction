
#> switch:welcome/journey/world/344
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/344_347
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2059.11,129.51,2082.02],Rotation:[-98.86f,13.29f],OnGround:0b}
tp 5317c4-0-0-3-0 2070.927 123.797 2080.639 -85.778 18.651
tp 5317c4-0-0-3-1 2069.506 124.166 2079.753 -91.665 17.701
tp 5317c4-0-0-3-2 2068.128 123.797 2081.417 -88.683 15.75
tp 5317c4-0-0-3-3 2066.421 123.0 2080.29 -85.359 11.355
execute as 5317c4-0-0-3-3 at @s run particle block{block_state:"minecraft:spruce_planks"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-3-3 at @s run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-3-4 2065.528 124.797 2081.096 -91.628 17.08

