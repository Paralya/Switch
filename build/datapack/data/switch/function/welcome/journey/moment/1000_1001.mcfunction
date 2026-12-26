
#> switch:welcome/journey/moment/1000_1001
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/moment/1000_1016
#

execute if score @s switch.welcome matches 1000..1000 run return run function switch:welcome/journey/moment/1000
execute if score @s switch.welcome matches 1001..1001 run return run function switch:welcome/journey/moment/1001

