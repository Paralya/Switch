
#> switch:welcome/choice/look/6
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/look/3_7
#

execute if score @s switch.welcome.look matches 6 run return 0
scoreboard players set @s switch.welcome.look 6
data merge entity @e[type=item_display,tag=switch.welcome.cube,distance=..2,limit=1] {start_interpolation:0,interpolation_duration:3,transformation:{left_rotation:[-0.0599f,-0.5123f,0.0358f,0.8560f]}}
execute unless score @s switch.welcome.side matches 11 run function switch:welcome/choice/side/11

