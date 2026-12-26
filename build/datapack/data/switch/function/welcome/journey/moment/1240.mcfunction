
#> switch:welcome/journey/moment/1240
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/moment/1240_1241
#

execute in minecraft:overworld run tp @s 10066.0 153.0 -10000.0 45.0 20.0

execute store result score #welcome_now switch.data run time query gametime
execute unless score #welcome_play_shoot switch.data = #welcome_now switch.data run function switch:welcome/journey/play_shoot

