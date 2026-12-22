
#> switch:competitive/shop/find_receiver
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/shop/choose_amount with storage switch:competitive temp
#
# @args		id (unknown)
#

$execute store result score #receiver switch.competitive run data get storage switch:competitive members[{id:$(id)}].group

