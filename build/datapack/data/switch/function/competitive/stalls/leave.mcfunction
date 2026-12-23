
#> switch:competitive/stalls/leave
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/joined
#			switch:competitive/stalls/clear [ as @a[tag=switch.competitive.in_shop] ]
#			switch:competitive/stalls/tick [ at @s ]
#

tag @s remove switch.competitive.in_shop
attribute @s entity_interaction_range base reset
scoreboard players set @s switch.competitive.looked_at 0
scoreboard players set @s switch.competitive.at_stall 0

