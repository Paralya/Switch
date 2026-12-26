
#> switch:welcome/choice/moment/43_45
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/moment/0_45
#

execute if score @s switch.welcome matches 43..43 run return run function switch:welcome/choice/moment/43
execute if score @s switch.welcome matches 44..44 run return run function switch:welcome/choice/moment/44
execute if score @s switch.welcome matches 45..45 run return run function switch:welcome/choice/moment/45

