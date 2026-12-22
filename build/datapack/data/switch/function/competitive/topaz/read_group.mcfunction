
#> switch:competitive/topaz/read_group
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/topaz/read with storage switch:competitive temp
#			switch:competitive/topaz/convert {group:$(group)}
#
# @args		group (int)
#

$scoreboard players operation #topaz switch.competitive = #group_$(group) switch.competitive.topaz
$scoreboard players operation #bought switch.competitive = #group_$(group) switch.competitive.bought
$scoreboard players operation #gift switch.competitive = #group_$(group) switch.competitive.gift

