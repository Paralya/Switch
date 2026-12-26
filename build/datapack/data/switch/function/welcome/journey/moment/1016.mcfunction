
#> switch:welcome/journey/moment/1016
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/moment/1014_1016
#

function switch:welcome/choice/clear
execute in minecraft:overworld run tp @s 10026.0 134.0 2094.0 -152.0 0.0

execute store result score #welcome_now switch.data run time query gametime
execute unless score #welcome_play_dodge switch.data = #welcome_now switch.data run function switch:welcome/journey/play_dodge

