
#> switch:welcome/choice/moment/19_25
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/moment/0_45
#

execute if score @s switch.welcome matches 19..19 run return run function switch:welcome/choice/moment/19
execute if score @s switch.welcome matches 21..21 run return run function switch:welcome/choice/moment/21
execute if score @s switch.welcome matches 23..23 run return run function switch:welcome/choice/moment/23
execute if score @s switch.welcome matches 25..25 run return run function switch:welcome/choice/moment/25

