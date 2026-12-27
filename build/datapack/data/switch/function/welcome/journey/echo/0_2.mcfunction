
#> switch:welcome/journey/echo/0_2
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/echo/0_33
#

execute if score @s switch.welcome.place matches 0..0 run return run function switch:welcome/journey/echo/0
execute if score @s switch.welcome.place matches 2..2 run return run function switch:welcome/journey/echo/2

