
#> switch:welcome/journey/travel
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/tick
#

scoreboard players add @s switch.welcome.place 1
execute if score @s switch.welcome.place matches 672.. run scoreboard players set @s switch.welcome.place 0
execute if score @s switch.welcome matches 1016..1687 run function switch:welcome/journey/world
execute if score @s switch.welcome matches 1128..1728 run function switch:welcome/journey/echo

