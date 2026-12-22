
#> switch:competitive/shop/add_point
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/shop/buy_point with storage switch:competitive temp
#
# @args		group (unknown)
#

$scoreboard players add #group_$(group) switch.competitive.points 1
$scoreboard players add #group_$(group) switch.competitive.bought 1

