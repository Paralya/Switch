
#> switch:competitive/dialog/players/list
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/dialog/players/main {color:"#FFB0B0",base:200000}
#			switch:competitive/dialog/players/list_others {color:"$(color)",base:$(base)}
#
# @args		base (int)
#			color (string)
#

$scoreboard players set #base switch.competitive $(base)
$data modify storage switch:competitive temp.color set value "$(color)"
data modify storage switch:competitive temp.members set from storage switch:competitive members
execute if data storage switch:competitive temp.members[0] run function switch:competitive/dialog/players/next_member with storage switch:competitive temp.members[0]

