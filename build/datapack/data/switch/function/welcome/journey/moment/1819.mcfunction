
#> switch:welcome/journey/moment/1819
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/moment/1816_1819
#

scoreboard players set #welcome_landed switch.data 1
kill @e[type=item_display,tag=switch.welcome.camera,distance=..2]
gamerule minecraft:spectators_generate_chunks true
execute in minecraft:overworld unless score @s switch.id matches 1.. run tp @s -500 69.69 -500 0 0
execute in minecraft:overworld if score @s switch.id matches 1.. run tp @s 0 69.69 0 0 0

