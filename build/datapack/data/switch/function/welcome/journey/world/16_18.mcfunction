
#> switch:welcome/journey/world/16_18
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/0_18
#

execute if score @s switch.welcome.place matches 16..16 run return run function switch:welcome/journey/world/16
execute if score @s switch.welcome.place matches 17..17 run return run function switch:welcome/journey/world/17
execute if score @s switch.welcome.place matches 18..18 run return run function switch:welcome/journey/world/18

