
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
scoreboard players set #crowd_changed switch.competitive 1
$execute unless score #group_$(group) switch.competitive.points matches 0.. run function switch:competitive/group/begin {group:$(group)}

