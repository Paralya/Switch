
#> switch:welcome/choice/look/-11
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/look/-12_-8
#

execute if score @s switch.welcome.look matches -11 run return 0
scoreboard players set @s switch.welcome.look -11
data merge entity @e[type=item_display,tag=switch.welcome.cube,distance=..2,limit=1] {start_interpolation:0,interpolation_duration:3,transformation:{left_rotation:[-0.0692f,-0.1233f,0.0086f,0.9899f]}}
execute unless score @s switch.welcome.side matches 10 run function switch:welcome/choice/side/10

