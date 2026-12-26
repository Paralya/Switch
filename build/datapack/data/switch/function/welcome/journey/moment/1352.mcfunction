
#> switch:welcome/journey/moment/1352
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/moment/1350_1352
#

execute in minecraft:overworld run tp @s 2055.0 131.0 2083.0 -103.0 16.0

execute store result score #welcome_now switch.data run time query gametime
execute unless score #welcome_play_betray switch.data = #welcome_now switch.data run function switch:welcome/journey/play_betray

