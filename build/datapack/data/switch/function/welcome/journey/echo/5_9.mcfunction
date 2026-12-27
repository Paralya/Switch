
#> switch:welcome/journey/echo/5_9
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/echo/0_33
#

execute if score @s switch.welcome.place matches 5..5 run return run function switch:welcome/journey/echo/5
execute if score @s switch.welcome.place matches 9..9 run return run function switch:welcome/journey/echo/9

