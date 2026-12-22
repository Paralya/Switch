
#> switch:competitive/dialog/players/next_member
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/dialog/players/list with storage switch:competitive temp.members[0]
#			switch:competitive/dialog/players/next_member with storage switch:competitive temp.members[0]
#
# @args		group (unknown)
#

$execute unless score #excluded switch.competitive matches $(group) run function switch:competitive/dialog/players/add_member with storage switch:competitive temp.members[0]
data remove storage switch:competitive temp.members[0]
execute if data storage switch:competitive temp.members[0] run function switch:competitive/dialog/players/next_member with storage switch:competitive temp.members[0]

