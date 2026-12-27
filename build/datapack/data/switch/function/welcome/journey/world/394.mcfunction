
#> switch:welcome/journey/world/394
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/393_396
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2074.23,123.8,2080.1],Rotation:[-83.79f,-26.0f],OnGround:1b}
tp 5317c4-0-0-3-0 2085.725 124.0 2080.631 -97.041 13.352
execute as 5317c4-0-0-3-0 at @s run particle block{block_state:"minecraft:spruce_planks"} ~ ~0.1 ~ 0 1.5 0 1 0
execute as 5317c4-0-0-3-0 at @s run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-3-1 2084.54 124.249 2079.484 -48.765 1.09
tp 5317c4-0-0-3-2 2084.716 123.5 2081.339 -97.636 -4.576
tp 5317c4-0-0-3-3 2080.079 123.0 2080.863 -113.148 0.406
execute as 5317c4-0-0-3-5 at @s run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.279f,-0.763f,0f],scale:[5.0f,5.0f,5.0f],left_rotation:{axis:[0f,0f,1f],angle:0.35f},right_rotation:{axis:[0f,0f,1f],angle:0f}}}

