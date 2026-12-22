
#> switch:competitive/group/begin
#
# @executed	as @a[tag=switch.competitive.moved] & at @s
#
# @within	switch:competitive/group/add_member {group:$(group)}
#
# @args		group (unknown)
#

$scoreboard players set #group_$(group) switch.competitive.points 0
$scoreboard players set #group_$(group) switch.competitive.topaz 0
$scoreboard players set #group_$(group) switch.competitive.bought 0
$scoreboard players set #group_$(group) switch.competitive.gift 0

