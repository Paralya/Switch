
#> switch:welcome/journey/world/580
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/579_582
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[6058.2,123.36,10055.75],Rotation:[-26.61f,14.32f],OnGround:0b}
tp 5317c4-0-0-5-0 6060.097 120.0 10061.807 -12.289 -4.13
tp 5317c4-0-0-5-1 6062.2 120.0 10061.498 0.145 -4.158
tp 5317c4-0-0-5-2 6060.95 120.495 10070.921 172.416 9.687
tp 5317c4-0-0-5-3 6071.066 120.0 10060.583 85.198 3.689
execute as 5317c4-0-0-5-3 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-4 6046.0 120.0 10050.5 -91.872 3.333
tp 5317c4-0-0-5-5 6074.0 120.0 10050.5 90.802 2.2
execute at @s run playsound entity.zombie.ambient ambient @s ^0 ^480000 ^ 100000 0.8

