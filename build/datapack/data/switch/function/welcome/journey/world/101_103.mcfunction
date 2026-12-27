
#> switch:welcome/journey/world/101_103
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/95_111
#

execute if score @s switch.welcome.place matches 101..101 run return run function switch:welcome/journey/world/101
execute if score @s switch.welcome.place matches 102..102 run return run function switch:welcome/journey/world/102
execute if score @s switch.welcome.place matches 103..103 run return run function switch:welcome/journey/world/103

