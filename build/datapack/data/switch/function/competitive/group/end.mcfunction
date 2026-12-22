
#> switch:competitive/group/end
#
# @executed	as @a[tag=switch.competitive.moved] & at @s
#
# @within	switch:competitive/group/forget {group:$(group)}
#
# @args		group (unknown)
#

$scoreboard players reset #group_$(group) switch.competitive.points
$scoreboard players reset #group_$(group) switch.competitive.topaz
$scoreboard players reset #group_$(group) switch.competitive.bought
$scoreboard players reset #group_$(group) switch.competitive.gift

