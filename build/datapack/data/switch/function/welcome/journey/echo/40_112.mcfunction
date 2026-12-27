
#> switch:welcome/journey/echo/40_112
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/echo/40_142
#

execute if score @s switch.welcome.place matches 40..40 run return run function switch:welcome/journey/echo/40
execute if score @s switch.welcome.place matches 112..112 run return run function switch:welcome/journey/echo/112

