
#> switch:welcome/journey/moment/1464
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/moment/1464_1465
#

execute in minecraft:overworld run tp @s 10010.0 157.0 -11951.5 -90.0 17.0

execute store result score #welcome_now switch.data run time query gametime
execute unless score #welcome_play_pillars switch.data = #welcome_now switch.data run function switch:welcome/journey/play_pillars

