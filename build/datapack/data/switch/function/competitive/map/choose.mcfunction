
#> switch:competitive/map/choose
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:maps/choose_map_for {id:"$(id)",maps:$(maps)}
#
# @args		maps (list)
#			id (string)
#

data modify storage switch:competitive temp.allowed set value []
data modify storage switch:competitive temp.unseen set value []
$data modify storage switch:competitive temp.maps set value $(maps)
$data modify storage switch:competitive temp.candidate set value {pool:"$(id)"}
function switch:competitive/map/next

data modify storage switch:temp maps_to_choose set from storage switch:competitive temp.unseen
execute unless data storage switch:competitive temp.unseen[0] run data modify storage switch:temp maps_to_choose set from storage switch:competitive temp.allowed
$execute unless data storage switch:competitive temp.allowed[0] run data modify storage switch:temp maps_to_choose set value $(maps)
function switch:maps/load

data modify storage switch:competitive temp.candidate.map set from storage switch:main map
function switch:competitive/map/remember with storage switch:competitive temp.candidate

