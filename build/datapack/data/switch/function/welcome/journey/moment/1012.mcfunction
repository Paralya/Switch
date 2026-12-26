
#> switch:welcome/journey/moment/1012
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/moment/1006_1012
#

kill @e[type=item_display,tag=switch.welcome.cube,distance=..2]
execute store result score #welcome_now switch.data run time query gametime
execute unless score #welcome_fly_dodge switch.data = #welcome_now switch.data run function switch:welcome/journey/fly_dodge

