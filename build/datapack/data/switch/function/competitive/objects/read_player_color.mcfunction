
#> switch:competitive/objects/read_player_color
#
# @executed	as @a[tag=switch.competitive.victim]
#
# @within	switch:competitive/objects/read_player with storage switch:competitive temp
#
# @args		aimed_group (unknown)
#

$data modify storage switch:competitive temp.aimed.color set from storage switch:competitive groups.$(aimed_group).color

