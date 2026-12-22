
#> switch:competitive/map/keep
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:competitive/map/next with storage switch:competitive temp.candidate
#
# @args		pool (unknown)
#			map (unknown)
#

$execute if data storage switch:competitive config.banned.$(pool).$(map) run return 0
data modify storage switch:competitive temp.allowed append from storage switch:competitive temp.candidate.map
$execute unless data storage switch:competitive seen.$(pool).$(map) run data modify storage switch:competitive temp.unseen append from storage switch:competitive temp.candidate.map

