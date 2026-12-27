
#> switch:welcome/journey/world/110_111
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/95_111
#

execute if score @s switch.welcome.place matches 110..110 run return run function switch:welcome/journey/world/110
execute if score @s switch.welcome.place matches 111..111 run return run function switch:welcome/journey/world/111

