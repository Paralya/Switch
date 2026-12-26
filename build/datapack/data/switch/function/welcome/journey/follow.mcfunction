
#> switch:welcome/journey/follow
#
# @executed	at @s
#
# @within	switch:welcome/journey/tick [ at @s ]
#

tp @s @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1]
execute at @s run spectate @e[tag=switch.welcome.camera,distance=..16,sort=nearest,limit=1] @s

