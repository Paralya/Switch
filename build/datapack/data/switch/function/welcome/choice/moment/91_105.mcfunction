
#> switch:welcome/choice/moment/91_105
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/moment/46_105
#

execute if score @s switch.welcome matches 91..91 run return run function switch:welcome/choice/moment/91
execute if score @s switch.welcome matches 98..98 run return run function switch:welcome/choice/moment/98
execute if score @s switch.welcome matches 105..105 run return run function switch:welcome/choice/moment/105

