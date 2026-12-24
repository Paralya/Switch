
#> switch:competitive/points/add_to_group
#
# @executed	as @a[tag=switch.competitive.player]
#
# @within	switch:competitive/points/award with storage switch:competitive temp
#
# @args		group (unknown)
#

$scoreboard players operation #group_$(group) switch.competitive.points += @s switch.competitive.earned
$scoreboard players operation #group_$(group) switch.competitive.won += @s switch.competitive.earned

