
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
$scoreboard players reset #group_$(group) switch.competitive.won
$scoreboard players reset #group_$(group) switch.competitive.taken
$scoreboard players reset #group_$(group) switch.competitive.converted
$scoreboard players reset #group_$(group) switch.competitive.lost
$scoreboard players reset #group_$(group) switch.competitive.own_curse
$scoreboard players reset #group_$(group) switch.competitive.own_double
$scoreboard players reset #group_$(group) switch.competitive.own_triple
$scoreboard players reset #group_$(group) switch.competitive.own_boost
$scoreboard players reset #group_$(group) switch.competitive.own_halve
$scoreboard players reset #group_$(group) switch.competitive.own_immunity
$scoreboard players reset #group_$(group) switch.competitive.own_theft
$scoreboard players reset #group_$(group) switch.competitive.own_hex
$scoreboard players reset #group_$(group) switch.competitive.own_blessing
$scoreboard players reset #group_$(group) switch.competitive.own_coup
$scoreboard players reset #group_$(group) switch.competitive.hexed
$scoreboard players reset #group_$(group) switch.competitive.blessed

