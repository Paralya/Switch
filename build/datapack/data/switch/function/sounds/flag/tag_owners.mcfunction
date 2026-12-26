
#> switch:sounds/flag/tag_owners
#
# @executed	as @e[type=item_display,tag=switch.flag,sort=random] & at @s & positioned ~ ~ ~
#
# @within	switch:sounds/flag/stolen
#			switch:sounds/flag/dropped
#			switch:sounds/flag/returned
#			switch:sounds/flag/captured
#

tag @a remove switch.sounds.flag_owner
execute if entity @s[tag=switch.blue_flag] run tag @a[team=switch.temp.blue] add switch.sounds.flag_owner
execute if entity @s[tag=switch.red_flag] run tag @a[team=switch.temp.red] add switch.sounds.flag_owner
execute if entity @s[tag=switch.blue_flag] run tag @a[team=switch.rush_the_point.blue] add switch.sounds.flag_owner
execute if entity @s[tag=switch.red_flag] run tag @a[team=switch.rush_the_point.red] add switch.sounds.flag_owner

