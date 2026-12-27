
#> switch:welcome/journey/echo/19_23
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/echo/0_33
#

execute if score @s switch.welcome.place matches 19..19 run return run function switch:welcome/journey/echo/19
execute if score @s switch.welcome.place matches 23..23 run return run function switch:welcome/journey/echo/23

