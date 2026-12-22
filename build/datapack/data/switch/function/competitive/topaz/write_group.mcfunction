
#> switch:competitive/topaz/write_group
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/topaz/pay with storage switch:competitive temp
#
# @args		group (unknown)
#

$scoreboard players operation #group_$(group) switch.competitive.topaz = #topaz switch.competitive
return 1

