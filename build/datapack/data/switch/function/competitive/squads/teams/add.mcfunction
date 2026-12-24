
#> switch:competitive/squads/teams/add
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:competitive/squads/teams/create {group:1,color:"red"}
#			switch:competitive/squads/teams/create {group:2,color:"blue"}
#			switch:competitive/squads/teams/create {group:3,color:"green"}
#			switch:competitive/squads/teams/create {group:4,color:"yellow"}
#			switch:competitive/squads/teams/create {group:5,color:"gold"}
#			switch:competitive/squads/teams/create {group:6,color:"dark_purple"}
#			switch:competitive/squads/teams/create {group:7,color:"aqua"}
#			switch:competitive/squads/teams/create {group:8,color:"light_purple"}
#			switch:competitive/squads/teams/create {group:9,color:"white"}
#			switch:competitive/squads/teams/create {group:10,color:"dark_gray"}
#			switch:competitive/squads/teams/create {group:11,color:"dark_green"}
#			switch:competitive/squads/teams/create {group:12,color:"dark_aqua"}
#			switch:competitive/squads/teams/create {group:13,color:"light_purple"}
#			switch:competitive/squads/teams/create {group:14,color:"dark_red"}
#			switch:competitive/squads/teams/create {group:15,color:"gray"}
#			switch:competitive/squads/teams/create {group:16,color:"gray"}
#			switch:competitive/squads/teams/create {group:17,color:"red"}
#			switch:competitive/squads/teams/create {group:18,color:"blue"}
#			switch:competitive/squads/teams/create {group:19,color:"green"}
#			switch:competitive/squads/teams/create {group:20,color:"yellow"}
#			switch:competitive/squads/teams/create {group:21,color:"gold"}
#			switch:competitive/squads/teams/create {group:22,color:"dark_purple"}
#			switch:competitive/squads/teams/create {group:23,color:"light_purple"}
#			switch:competitive/squads/teams/create {group:24,color:"dark_gray"}
#
# @args		group (int)
#			color (string)
#

$team add switch.squad.$(group)
$team modify switch.squad.$(group) color $(color)
$team modify switch.squad.$(group) friendlyFire false
$team join switch.squad.$(group) @a[tag=!detached,scores={switch.competitive.group=$(group)}]

