
#> switch:welcome/choice/look/-6
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/look/-7_-3
#

execute if score @s switch.welcome.look matches -6 run return 0
scoreboard players set @s switch.welcome.look -6
data merge entity @e[type=item_display,tag=switch.welcome.cube,distance=..2,limit=1] {start_interpolation:0,interpolation_duration:3,transformation:{left_rotation:[-0.0677f,-0.2430f,0.0170f,0.9675f]}}
execute unless score @s switch.welcome.side matches 10 run function switch:welcome/choice/side/10

