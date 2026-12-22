
#> switch:competitive/group/add_member
#
# @executed	as @a[tag=switch.competitive.moved] & at @s
#
# @within	switch:competitive/group/join with storage switch:competitive temp
#
# @args		name (unknown)
#			id (unknown)
#			group (unknown)
#

$data modify storage switch:competitive members append value {name:"$(name)",id:$(id),group:$(group)}
$execute unless score #group_$(group) switch.competitive.points matches 0.. run scoreboard players set #group_$(group) switch.competitive.points 0

