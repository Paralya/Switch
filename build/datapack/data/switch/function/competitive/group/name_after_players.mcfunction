
#> switch:competitive/group/name_after_players
#
# @within	switch:competitive/load
#			switch:competitive/group/complete
#			switch:competitive/group/add_latecomer
#

execute unless score #size switch.competitive matches 1 run return 0
data modify storage switch:competitive temp.left set from storage switch:competitive members
execute if data storage switch:competitive temp.left[0] run function switch:competitive/group/name_next with storage switch:competitive temp.left[0]

