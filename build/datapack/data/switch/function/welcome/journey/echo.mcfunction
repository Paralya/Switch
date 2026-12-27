
#> switch:welcome/journey/echo
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/travel
#

execute if score @s switch.welcome.place matches 0..33 run return run function switch:welcome/journey/echo/0_33
execute if score @s switch.welcome.place matches 40..142 run return run function switch:welcome/journey/echo/40_142
execute if score @s switch.welcome.place matches 145..250 run return run function switch:welcome/journey/echo/145_250
execute if score @s switch.welcome.place matches 254..359 run return run function switch:welcome/journey/echo/254_359
execute if score @s switch.welcome.place matches 362..467 run return run function switch:welcome/journey/echo/362_467
execute if score @s switch.welcome.place matches 471..593 run return run function switch:welcome/journey/echo/471_593

