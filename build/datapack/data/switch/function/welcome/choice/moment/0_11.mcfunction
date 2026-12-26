
#> switch:welcome/choice/moment/0_11
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/moment/0_45
#

execute if score @s switch.welcome matches 0..0 run return run function switch:welcome/choice/moment/0
execute if score @s switch.welcome matches 7..7 run return run function switch:welcome/choice/moment/7
execute if score @s switch.welcome matches 9..9 run return run function switch:welcome/choice/moment/9
execute if score @s switch.welcome matches 11..11 run return run function switch:welcome/choice/moment/11

