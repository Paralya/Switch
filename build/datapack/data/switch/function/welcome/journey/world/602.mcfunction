
#> switch:welcome/journey/world/602
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/602_605
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[6057.81,121.53,10059.98],Rotation:[-48.92f,4.32f],OnGround:1b}
tp 5317c4-0-0-5-0 6060.563 120.0 10061.745 14.294 5.564
tp 5317c4-0-0-5-1 6062.036 120.0 10062.178 35.62 5.784
execute as 5317c4-0-0-5-1 at @s run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-5-2 6059.253 120.648 10066.166 193.249 9.042
tp 5317c4-0-0-5-3 6064.11 120.0 10061.7 77.963 19.495
tp 5317c4-0-0-5-4 6047.081 120.0 10050.45 -92.746 8.995
execute as 5317c4-0-0-5-4 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-5 6072.918 120.0 10050.488 90.911 8.29
execute as 5317c4-0-0-5-5 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0

