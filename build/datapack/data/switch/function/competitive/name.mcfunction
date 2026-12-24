
#> switch:competitive/name
#
# @executed	as @a[tag=switch.competitive.moved] & at @s
#
# @within	switch:competitive/group/join
#			switch:competitive/group/name_undecided
#			switch:competitive/dialog/players/add_newcomer
#			switch:competitive/request/ask
#			switch:competitive/objects/read_player
#			switch:competitive/history/note
#

# As a player: storage temp.name
function switch:utils/read_profile
data modify storage switch:competitive temp.name set from storage switch:temp profile.name

