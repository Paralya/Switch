
#> switch:welcome/journey/world/0_111
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world
#

execute if score @s switch.welcome.place matches 0..18 run return run function switch:welcome/journey/world/0_18
execute if score @s switch.welcome.place matches 19..37 run return run function switch:welcome/journey/world/19_37
execute if score @s switch.welcome.place matches 38..56 run return run function switch:welcome/journey/world/38_56
execute if score @s switch.welcome.place matches 57..75 run return run function switch:welcome/journey/world/57_75
execute if score @s switch.welcome.place matches 76..94 run return run function switch:welcome/journey/world/76_94
execute if score @s switch.welcome.place matches 95..111 run return run function switch:welcome/journey/world/95_111

