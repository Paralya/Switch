
#> switch:competitive/group/remove_member
#
# @executed	as @a[tag=switch.competitive.moved] & at @s
#
# @within	switch:competitive/group/leave with storage switch:competitive temp
#			switch:competitive/group/trim_group with storage switch:competitive temp.members[-1]
#			switch:competitive/group/remove_by_host with storage switch:competitive temp
#
# @args		id (unknown)
#

$execute unless data storage switch:competitive members[{id:$(id)}] run return fail
$data modify storage switch:competitive temp merge from storage switch:competitive members[{id:$(id)}]
$data remove storage switch:competitive members[{id:$(id)}]
scoreboard players set #crowd_changed switch.competitive 1
function switch:competitive/group/forget with storage switch:competitive temp

