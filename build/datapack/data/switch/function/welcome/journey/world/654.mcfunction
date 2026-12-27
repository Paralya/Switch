
#> switch:welcome/journey/world/654
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/652_654
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[6059.8,121.2,10052.8],Rotation:[-4.0f,-5.0f],OnGround:1b}
tp 5317c4-0-0-5-0 6058.516 120.753 10055.884 -163.658 11.55
tp 5317c4-0-0-5-1 6060.658 120.0 10058.274 -236.6 6.364
execute as 5317c4-0-0-5-1 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-2 6058.046 121.249 10059.177 194.661 -4.163
tp 5317c4-0-0-5-3 6061.334 120.753 10058.869 124.936 4.076
tp 5317c4-0-0-5-4 6057.809 120.0 10050.483 -2.376 -2.121
tp 5317c4-0-0-5-5 6061.944 120.0 10050.443 0.079 3.626
execute at @s run playsound entity.zombie.ambient ambient @s ^0 ^320000 ^ 100000 1.1

