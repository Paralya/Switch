
#> switch:welcome/journey/world/4_7
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/0_18
#

execute if score @s switch.welcome.place matches 4..4 run return run function switch:welcome/journey/world/4
execute if score @s switch.welcome.place matches 5..5 run return run function switch:welcome/journey/world/5
execute if score @s switch.welcome.place matches 6..6 run return run function switch:welcome/journey/world/6
execute if score @s switch.welcome.place matches 7..7 run return run function switch:welcome/journey/world/7

