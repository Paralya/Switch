
#> switch:welcome/choice/look/1
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/look/-2_2
#

execute if score @s switch.welcome.look matches 1 run return 0
scoreboard players set @s switch.welcome.look 1
data merge entity @e[type=item_display,tag=switch.welcome.cube,distance=..2,limit=1] {start_interpolation:0,interpolation_duration:3,transformation:{left_rotation:[-0.0638f,-0.4042f,0.0283f,0.9120f]}}
execute unless score @s switch.welcome.side matches 0 run function switch:welcome/choice/side/0

