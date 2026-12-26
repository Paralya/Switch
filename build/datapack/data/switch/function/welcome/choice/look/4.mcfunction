
#> switch:welcome/choice/look/4
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/look/3_7
#

execute if score @s switch.welcome.look matches 4 run return 0
scoreboard players set @s switch.welcome.look 4
data merge entity @e[type=item_display,tag=switch.welcome.cube,distance=..2,limit=1] {start_interpolation:0,interpolation_duration:3,transformation:{left_rotation:[-0.0615f,-0.4699f,0.0329f,0.8800f]}}
execute unless score @s switch.welcome.side matches 0 run function switch:welcome/choice/side/0

