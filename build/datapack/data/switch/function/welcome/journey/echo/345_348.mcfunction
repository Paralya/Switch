
#> switch:welcome/journey/echo/345_348
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/echo/254_359
#

execute if score @s switch.welcome.place matches 345..345 run return run function switch:welcome/journey/echo/345
execute if score @s switch.welcome.place matches 348..348 run return run function switch:welcome/journey/echo/348

