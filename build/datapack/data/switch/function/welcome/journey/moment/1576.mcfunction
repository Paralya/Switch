
#> switch:welcome/journey/moment/1576
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/moment/1575_1576
#

execute in minecraft:overworld run tp @s 6056.0 131.0 10044.0 -15.0 32.0

execute store result score #welcome_now switch.data run time query gametime
execute unless score #welcome_play_survive switch.data = #welcome_now switch.data run function switch:welcome/journey/play_survive

