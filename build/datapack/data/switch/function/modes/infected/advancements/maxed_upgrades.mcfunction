
#> switch:modes/infected/advancements/maxed_upgrades
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/joined
#			switch:shop/trigger
#

execute if score @s switch.infected.sword matches 10.. run advancement grant @s only switch:visible/113
execute if score @s switch.infected.armor matches 10.. run advancement grant @s only switch:visible/113
execute if score @s switch.infected.zombie_speed matches 10.. run advancement grant @s only switch:visible/114

