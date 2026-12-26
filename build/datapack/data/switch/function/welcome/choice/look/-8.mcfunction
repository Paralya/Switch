
#> switch:welcome/choice/look/-8
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/look/-12_-8
#

execute if score @s switch.welcome.look matches -8 run return 0
scoreboard players set @s switch.welcome.look -8
data merge entity @e[type=item_display,tag=switch.welcome.cube,distance=..2,limit=1] {start_interpolation:0,interpolation_duration:3,transformation:{left_rotation:[-0.0684f,-0.1955f,0.0137f,0.9782f]}}
execute unless score @s switch.welcome.side matches 10 run function switch:welcome/choice/side/10

