
#> switch:welcome/journey/world
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/travel
#

execute if score @s switch.welcome.place matches 0..111 run return run function switch:welcome/journey/world/0_111
execute if score @s switch.welcome.place matches 112..223 run return run function switch:welcome/journey/world/112_223
execute if score @s switch.welcome.place matches 224..335 run return run function switch:welcome/journey/world/224_335
execute if score @s switch.welcome.place matches 336..447 run return run function switch:welcome/journey/world/336_447
execute if score @s switch.welcome.place matches 448..559 run return run function switch:welcome/journey/world/448_559
execute if score @s switch.welcome.place matches 560..671 run return run function switch:welcome/journey/world/560_671

