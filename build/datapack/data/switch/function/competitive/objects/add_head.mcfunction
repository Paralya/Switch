
#> switch:competitive/objects/add_head
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/objects/list_group with storage switch:competitive temp.members[0]
#			switch:competitive/objects/add_head with storage switch:competitive temp.members[0]
#
# @args		name (unknown)
#

$data modify storage switch:competitive temp.button.heads append value {object:"player",player:{name:"$(name)"}}
data remove storage switch:competitive temp.members[0]
execute if data storage switch:competitive temp.members[0] run function switch:competitive/objects/add_head with storage switch:competitive temp.members[0]

