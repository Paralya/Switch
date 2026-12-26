
#> switch:welcome/journey/moment/1128
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/moment/1128_1129
#

execute in minecraft:overworld run tp @s 2010.0 98.0 -5916.0 242.0 30.0

execute store result score #welcome_now switch.data run time query gametime
execute unless score #welcome_play_dig switch.data = #welcome_now switch.data run function switch:welcome/journey/play_dig

