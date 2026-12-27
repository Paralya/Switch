
#> switch:welcome/journey/world/356
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/355_358
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2064.15,127.49,2080.96],Rotation:[-93.99f,9.78f],OnGround:0b}
tp 5317c4-0-0-3-0 2074.758 123.797 2080.924 -86.892 25.725
tp 5317c4-0-0-3-1 2073.377 124.166 2079.705 -89.288 24.414
tp 5317c4-0-0-3-2 2071.971 123.797 2081.486 -90.203 23.07
tp 5317c4-0-0-3-3 2070.176 123.0 2080.567 -88.401 11.978
execute as 5317c4-0-0-3-3 at @s run particle block{block_state:"minecraft:spruce_planks"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-3-3 at @s run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-3-4 2069.284 124.177 2081.03 -91.162 16.359

