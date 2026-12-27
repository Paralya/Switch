
#> switch:welcome/journey/world/502_504
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/486_504
#

execute if score @s switch.welcome.place matches 502..502 run return run function switch:welcome/journey/world/502
execute if score @s switch.welcome.place matches 503..503 run return run function switch:welcome/journey/world/503
execute if score @s switch.welcome.place matches 504..504 run return run function switch:welcome/journey/world/504

