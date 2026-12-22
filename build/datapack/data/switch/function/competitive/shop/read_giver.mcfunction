
#> switch:competitive/shop/read_giver
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/shop/give_to with storage switch:competitive temp
#
# @args		group (unknown)
#

$data modify storage switch:competitive temp.giver set from storage switch:competitive groups.$(group)
$scoreboard players operation #group_$(group) switch.competitive.gift -= #cost switch.competitive

