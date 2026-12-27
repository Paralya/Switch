
#> switch:welcome/journey/echo/0_33
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/echo
#

execute if score @s switch.welcome.place matches 0..2 run return run function switch:welcome/journey/echo/0_2
execute if score @s switch.welcome.place matches 5..9 run return run function switch:welcome/journey/echo/5_9
execute if score @s switch.welcome.place matches 12..16 run return run function switch:welcome/journey/echo/12_16
execute if score @s switch.welcome.place matches 19..23 run return run function switch:welcome/journey/echo/19_23
execute if score @s switch.welcome.place matches 26..30 run return run function switch:welcome/journey/echo/26_30
execute if score @s switch.welcome.place matches 33..33 run return run function switch:welcome/journey/echo/33

