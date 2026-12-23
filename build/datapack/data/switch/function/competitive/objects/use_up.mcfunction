
#> switch:competitive/objects/use_up
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/objects/use_double with storage switch:competitive temp.deed
#			switch:competitive/objects/use_triple with storage switch:competitive temp.deed
#			switch:competitive/objects/use_boost_slot with storage switch:competitive temp.deed
#			switch:competitive/objects/use_halve_slot with storage switch:competitive temp.deed
#			switch:competitive/objects/use_immunity_slot with storage switch:competitive temp.deed
#			switch:competitive/objects/use_curse with storage switch:competitive temp.deed
#			switch:competitive/objects/use_theft_group with storage switch:competitive temp.deed
#			switch:competitive/objects/use_hex_group with storage switch:competitive temp.deed
#			switch:competitive/objects/use_blessing_group with storage switch:competitive temp.deed
#			switch:competitive/objects/coup/start with storage switch:competitive temp.deed
#
# @args		key (string)
#			group (unknown)
#

$scoreboard players remove #group_$(group) switch.competitive.own_$(key) 1

