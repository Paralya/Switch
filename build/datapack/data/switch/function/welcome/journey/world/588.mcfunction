
#> switch:welcome/journey/world/588
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/587_590
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[6058.17,121.89,10059.43],Rotation:[-38.43f,8.07f],OnGround:0b}
tp 5317c4-0-0-5-0 6060.052 120.0 10061.465 0.456 2.431
tp 5317c4-0-0-5-1 6062.144 120.0 10062.585 14.425 3.867
tp 5317c4-0-0-5-2 6058.916 120.0 10069.416 184.793 4.018
execute as 5317c4-0-0-5-2 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-3 6068.54 120.0 10060.892 77.822 4.335
execute as 5317c4-0-0-5-3 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-5-3 at @s run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-5-4 6046.0 120.0 10050.5 -91.306 3.624
tp 5317c4-0-0-5-5 6074.0 120.0 10050.5 89.354 3.609

