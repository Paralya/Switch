
#> switch:welcome/journey/world/0_18
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/world/0_111
#

execute if score @s switch.welcome.place matches 0..3 run return run function switch:welcome/journey/world/0_3
execute if score @s switch.welcome.place matches 4..7 run return run function switch:welcome/journey/world/4_7
execute if score @s switch.welcome.place matches 8..11 run return run function switch:welcome/journey/world/8_11
execute if score @s switch.welcome.place matches 12..15 run return run function switch:welcome/journey/world/12_15
execute if score @s switch.welcome.place matches 16..18 run return run function switch:welcome/journey/world/16_18

