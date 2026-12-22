
#> switch:competitive/board/read_members
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/board/next_group with storage switch:competitive temp.row
#
# @args		group (unknown)
#

$scoreboard players set #left_$(group) switch.competitive -1
data modify storage switch:competitive temp.row.members set value []
$data modify storage switch:competitive temp.row.members append from storage switch:competitive members[{group:$(group)}]
$data modify storage switch:competitive temp.row.item set from storage switch:competitive groups.$(group).item

