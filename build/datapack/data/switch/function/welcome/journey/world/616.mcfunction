
#> switch:welcome/journey/world/616
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/614_616
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[6057.95,121.36,10059.71],Rotation:[-49.75f,2.37f],OnGround:0b}
tp 5317c4-0-0-5-0 6059.114 120.797 10063.329 -2.478 29.311
tp 5317c4-0-0-5-1 6061.626 120.0 10063.574 -118.108 22.32
execute as 5317c4-0-0-5-1 at @s run damage @s 1
execute as 5317c4-0-0-5-1 at @s run playsound minecraft:entity.zombie.hurt ambient @a[distance=..64] ~ ~ ~ 1
execute as 5317c4-0-0-5-1 at @s run particle lava ~ ~1 ~ 0.35 0.5 0.35 0 5 force @a[distance=..64]
tp 5317c4-0-0-5-2 6058.828 120.737 10065.458 185.764 -4.386
tp 5317c4-0-0-5-3 6061.949 121.249 10061.632 70.096 4.076
tp 5317c4-0-0-5-4 6050.987 120.0 10050.236 -93.549 8.337
execute as 5317c4-0-0-5-4 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-5 6069.007 120.0 10050.415 90.341 8.786
execute as 5317c4-0-0-5-5 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0

