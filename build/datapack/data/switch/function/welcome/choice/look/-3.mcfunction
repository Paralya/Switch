
#> switch:welcome/choice/look/-3
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/look/-7_-3
#

execute if score @s switch.welcome.look matches -3 run return 0
scoreboard players set @s switch.welcome.look -3
data merge entity @e[type=item_display,tag=switch.welcome.cube,distance=..2,limit=1] {start_interpolation:0,interpolation_duration:3,transformation:{left_rotation:[-0.0662f,-0.3132f,0.0219f,0.9471f]}}
execute unless score @s switch.welcome.side matches 0 run function switch:welcome/choice/side/0

