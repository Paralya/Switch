
#> switch:welcome/journey/world/406
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/405_408
#

data merge entity @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] {Pos:[2074.3,123.8,2080.15],Rotation:[-83.0f,-26.0f],OnGround:1b}
tp 5317c4-0-0-3-0 2088.456 124.0 2080.11 -143.24 -10.053
execute as 5317c4-0-0-3-0 at @s run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
tp 5317c4-0-0-3-1 2085.7 124.749 2079.495 -55.175 -35.742
tp 5317c4-0-0-3-2 2084.927 123.5 2081.331 -111.412 -19.1
tp 5317c4-0-0-3-3 2080.079 123.0 2080.863 -102.255 -7.307
execute as 5317c4-0-0-3-3 at @s run data modify entity @s pose set value "crouching"
tp 5317c4-0-0-3-4 2075.888 122.5 2080.889 -244.799 9.936
execute as 5317c4-0-0-3-5 at @s run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.110f,-0.641f,0f],scale:[4f,4f,4f],left_rotation:{axis:[0f,0f,1f],angle:0.17f},right_rotation:{axis:[0f,0f,1f],angle:0f}}}

