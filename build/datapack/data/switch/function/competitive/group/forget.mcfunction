
#> switch:competitive/group/forget
#
# @executed	as @a[tag=switch.competitive.moved] & at @s
#
# @within	switch:competitive/group/remove_member with storage switch:competitive temp
#
# @args		name (unknown)
#			group (unknown)
#

$scoreboard players reset $(name) switch.competitive.group
$execute unless data storage switch:competitive members[{group:$(group)}] run scoreboard players reset #group_$(group) switch.competitive.points
$execute unless data storage switch:competitive members[{group:$(group)}] run data remove storage switch:competitive refusals[{group:$(group)}]

