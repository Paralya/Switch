
#> switch:welcome/choice/moment/33_42
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/moment/0_45
#

execute if score @s switch.welcome matches 33..33 run return run function switch:welcome/choice/moment/33
execute if score @s switch.welcome matches 35..35 run return run function switch:welcome/choice/moment/35
execute if score @s switch.welcome matches 37..37 run return run function switch:welcome/choice/moment/37
execute if score @s switch.welcome matches 42..42 run return run function switch:welcome/choice/moment/42

