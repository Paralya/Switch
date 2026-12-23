
#> switch:competitive/objects/read_names
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/objects/use_theft_group with storage switch:competitive temp
#			switch:competitive/objects/use_hex_group with storage switch:competitive temp
#
# @args		group (unknown)
#			target (unknown)
#

$data modify storage switch:competitive temp.actor set from storage switch:competitive groups.$(group)
$data modify storage switch:competitive temp.aimed set from storage switch:competitive groups.$(target)

