
#> switch:modes/sheepwars/advancements/maxed_upgrades
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/joined
#			switch:shop/trigger
#

execute if score @s switch.sheepwars.kit_health matches 4.. run advancement grant @s only switch:visible/112
execute if score @s switch.sheepwars.kit_bow matches 4.. run advancement grant @s only switch:visible/112
execute if score @s switch.sheepwars.kit_sword matches 4.. run advancement grant @s only switch:visible/112
execute if score @s switch.sheepwars.kit_more_sheep matches 4.. run advancement grant @s only switch:visible/112
execute if score @s switch.sheepwars.kit_builder matches 4.. run advancement grant @s only switch:visible/112
execute if score @s switch.sheepwars.kit_mobility matches 4.. run advancement grant @s only switch:visible/112
execute if score @s switch.sheepwars.kit_armored_sheep matches 4.. run advancement grant @s only switch:visible/112

