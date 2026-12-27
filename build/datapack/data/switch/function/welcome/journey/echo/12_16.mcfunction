
#> switch:welcome/journey/echo/12_16
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/echo/0_33
#

execute if score @s switch.welcome.place matches 12..12 run return run function switch:welcome/journey/echo/12
execute if score @s switch.welcome.place matches 16..16 run return run function switch:welcome/journey/echo/16

