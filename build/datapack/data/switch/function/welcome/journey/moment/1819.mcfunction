
#> switch:welcome/journey/moment/1819
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/moment/1792_1819
#

execute in minecraft:overworld unless score @s switch.id matches 1.. run tp @s -500 69.69 -500 0 0
execute in minecraft:overworld if score @s switch.id matches 1.. run tp @s 0 69.69 0 0 0

