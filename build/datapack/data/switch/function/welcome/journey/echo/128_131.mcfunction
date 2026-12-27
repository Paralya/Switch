
#> switch:welcome/journey/echo/128_131
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/echo/40_142
#

execute if score @s switch.welcome.place matches 128..128 run return run function switch:welcome/journey/echo/128
execute if score @s switch.welcome.place matches 131..131 run return run function switch:welcome/journey/echo/131

