
#> switch:welcome/journey/world/666
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/664_666
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[6059.8,121.64,10047.62],Rotation:[0.0f,0.45f],OnGround:1b}
tp 5317c4-0-0-5-0 6059.305 120.0 10052.192 -171.255 15.361
execute as 5317c4-0-0-5-0 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-1 6059.658 120.0 10055.092 -195.791 18.015
execute as 5317c4-0-0-5-1 at @s run playsound minecraft:block.sand.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute as 5317c4-0-0-5-1 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-2 6058.4 121.933 10057.823 189.398 15.488
tp 5317c4-0-0-5-3 6060.335 121.428 10057.551 157.14 16.058
tp 5317c4-0-0-5-4 6058.219 120.0 10051.288 -1.338 -7.085
execute as 5317c4-0-0-5-4 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
tp 5317c4-0-0-5-5 6061.43 120.0 10051.225 9.283 -3.41
execute as 5317c4-0-0-5-5 at @s run particle block{block_state:"minecraft:sand"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as @s at @s run playsound block.wooden_trapdoor.close ambient @s ~ ~ ~ 0.8 1.5

