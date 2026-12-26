
#> switch:welcome/journey/moment/1002_1003
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/moment/1000_1016
#

execute if score @s switch.welcome matches 1002..1002 run return run function switch:welcome/journey/moment/1002
execute if score @s switch.welcome matches 1003..1003 run return run function switch:welcome/journey/moment/1003

