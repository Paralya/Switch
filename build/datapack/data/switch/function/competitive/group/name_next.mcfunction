
#> switch:competitive/group/name_next
#
# @within	switch:competitive/group/name_after_players with storage switch:competitive temp.left[0]
#			switch:competitive/group/name_next with storage switch:competitive temp.left[0]
#
# @args		group (unknown)
#			name (unknown)
#

$data modify storage switch:competitive temp.named set from storage switch:competitive groups.$(group)
$data modify storage switch:competitive temp.named merge value {name:"$(name)",group:$(group)}
function switch:competitive/group/name_after with storage switch:competitive temp.named
data remove storage switch:competitive temp.left[0]
execute if data storage switch:competitive temp.left[0] run function switch:competitive/group/name_next with storage switch:competitive temp.left[0]

