
#> switch:welcome/choice/moment/7
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/moment/0_11
#

data merge entity @e[type=item_display,tag=switch.welcome.cube,distance=..2,limit=1] {start_interpolation:0,interpolation_duration:2,transformation:{scale:[1.7f,1.7f,1.7f],translation:[0f,-12.7677f,38.6485f],left_rotation:[0.3450f,-0.1558f,0.0582f,-0.9238f]}}
execute as @s at @s run playsound entity.breeze.inhale ambient @s ~ ~ ~ 1 0.8

