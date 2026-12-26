
#> switch:welcome/choice/look/10
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/look/8_12
#

execute if score @s switch.welcome.look matches 10 run return 0
scoreboard players set @s switch.welcome.look 10
data merge entity @e[type=item_display,tag=switch.welcome.cube,distance=..2,limit=1] {start_interpolation:0,interpolation_duration:3,transformation:{left_rotation:[-0.0561f,-0.5934f,0.0415f,0.8019f]}}
execute unless score @s switch.welcome.side matches 11 run function switch:welcome/choice/side/11

