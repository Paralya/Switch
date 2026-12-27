
#> switch:welcome/journey/world/0_3
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/0_18
#

execute if score @s switch.welcome.place matches 0..0 run return run function switch:welcome/journey/world/0
execute if score @s switch.welcome.place matches 1..1 run return run function switch:welcome/journey/world/1
execute if score @s switch.welcome.place matches 2..2 run return run function switch:welcome/journey/world/2
execute if score @s switch.welcome.place matches 3..3 run return run function switch:welcome/journey/world/3

