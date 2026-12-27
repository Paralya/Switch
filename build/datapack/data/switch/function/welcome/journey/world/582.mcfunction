
#> switch:welcome/journey/world/582
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/579_582
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[6058.2,122.73,10057.37],Rotation:[-30.05f,12.15f],OnGround:1b}
tp 5317c4-0-0-5-0 6060.079 120.0 10061.722 -9.889 -3.132
tp 5317c4-0-0-5-1 6062.19 120.0 10061.83 3.078 -2.851
tp 5317c4-0-0-5-2 6060.49 120.0 10070.731 175.027 7.014
execute as 5317c4-0-0-5-2 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-5-2 at @s run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-5-3 6070.448 120.0 10060.637 84.646 3.736
execute as 5317c4-0-0-5-3 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-4 6046.0 120.0 10050.5 -91.605 3.612
tp 5317c4-0-0-5-5 6074.0 120.0 10050.5 90.092 2.417

