
#> switch:competitive/map/next
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:competitive/map/choose
#			switch:competitive/map/next
#

data modify storage switch:competitive temp.candidate.map set from storage switch:competitive temp.maps[0]
function switch:competitive/map/keep with storage switch:competitive temp.candidate
data remove storage switch:competitive temp.maps[0]
execute if data storage switch:competitive temp.maps[0] run function switch:competitive/map/next

