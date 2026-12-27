
#> switch:welcome/journey/echo/26_30
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/echo/0_33
#

execute if score @s switch.welcome.place matches 26..26 run return run function switch:welcome/journey/echo/26
execute if score @s switch.welcome.place matches 30..30 run return run function switch:welcome/journey/echo/30

