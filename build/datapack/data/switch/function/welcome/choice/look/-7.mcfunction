
#> switch:welcome/choice/look/-7
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/look/-7_-3
#

execute if score @s switch.welcome.look matches -7 run return 0
scoreboard players set @s switch.welcome.look -7
data merge entity @e[type=item_display,tag=switch.welcome.cube,distance=..2,limit=1] {start_interpolation:0,interpolation_duration:3,transformation:{left_rotation:[-0.0680f,-0.2193f,0.0153f,0.9732f]}}
execute unless score @s switch.welcome.side matches 10 run function switch:welcome/choice/side/10

