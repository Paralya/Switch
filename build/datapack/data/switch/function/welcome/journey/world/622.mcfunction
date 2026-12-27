
#> switch:welcome/journey/world/622
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/621_624
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[6058.05,121.32,10059.5],Rotation:[-48.57f,1.36f],OnGround:1b}
tp 5317c4-0-0-5-0 6058.733 120.433 10063.819 -112.701 -0.623
tp 5317c4-0-0-5-1 6062.054 120.0 10063.444 -192.772 35.688
tp 5317c4-0-0-5-2 6058.861 120.048 10066.04 188.006 20.926
tp 5317c4-0-0-5-3 6060.688 120.121 10061.319 47.944 24.962
tp 5317c4-0-0-5-4 6052.669 120.0 10050.189 -90.052 9.09
execute as 5317c4-0-0-5-4 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-5-4 at @s run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-5-5 6067.323 120.0 10050.416 90.279 10.444
execute as 5317c4-0-0-5-5 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-5-5 at @s run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3

