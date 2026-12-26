
#> switch:welcome/choice/look/-2
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/look/-2_2
#

execute if score @s switch.welcome.look matches -2 run return 0
scoreboard players set @s switch.welcome.look -2
data merge entity @e[type=item_display,tag=switch.welcome.cube,distance=..2,limit=1] {start_interpolation:0,interpolation_duration:3,transformation:{left_rotation:[-0.0657f,-0.3363f,0.0235f,0.9392f]}}
execute unless score @s switch.welcome.side matches 0 run function switch:welcome/choice/side/0

