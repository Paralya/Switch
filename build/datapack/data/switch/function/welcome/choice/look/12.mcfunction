
#> switch:welcome/choice/look/12
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/look/8_12
#

execute if score @s switch.welcome.look matches 12 run return 0
scoreboard players set @s switch.welcome.look 12
data merge entity @e[type=item_display,tag=switch.welcome.cube,distance=..2,limit=1] {start_interpolation:0,interpolation_duration:3,transformation:{left_rotation:[-0.0540f,-0.6318f,0.0442f,0.7720f]}}
execute unless score @s switch.welcome.side matches 11 run function switch:welcome/choice/side/11

