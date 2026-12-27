
#> switch:welcome/journey/world/634
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/633_635
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[6058.6,121.2,10057.6],Rotation:[-34.0f,-1.0f],OnGround:1b}
tp 5317c4-0-0-5-0 6059.465 120.0 10061.956 -89.839 8.229
tp 5317c4-0-0-5-1 6061.552 120.0 10062.797 -277.222 5.982
tp 5317c4-0-0-5-2 6058.583 120.42 10063.738 176.316 16.557
tp 5317c4-0-0-5-3 6064.176 120.0 10060.232 58.977 11.026
tp 5317c4-0-0-5-4 6056.036 120.0 10050.21 -89.034 9.444
execute as 5317c4-0-0-5-4 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-5-4 at @s run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-5-5 6063.957 120.0 10050.341 89.956 9.813
execute as 5317c4-0-0-5-5 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-5-5 at @s run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute at @s run playsound entity.zombie.ambient ambient @s ^0 ^0 ^ 100000 1

