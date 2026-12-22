
#> switch:competitive/dialog/players/add_member
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/dialog/players/main with storage switch:competitive temp.members[0]
#			switch:competitive/dialog/players/add_member with storage switch:competitive temp.members[0]
#
# @args		name (string)
#			group (unknown)
#			id (unknown)
#

$data modify storage switch:competitive temp.button set value {name:"$(name)",color:"red"}
$execute if score @s switch.lang matches 0 run data modify storage switch:competitive temp.button.detail set from storage switch:competitive groups.$(group).fr
$execute if score @s switch.lang matches 1 run data modify storage switch:competitive temp.button.detail set from storage switch:competitive groups.$(group).en
$scoreboard players set #trigger switch.competitive $(id)
execute store result storage switch:competitive temp.button.trigger int 1 run scoreboard players add #trigger switch.competitive 200000
function switch:competitive/dialog/players/add_button with storage switch:competitive temp.button

data remove storage switch:competitive temp.members[0]
execute if data storage switch:competitive temp.members[0] run function switch:competitive/dialog/players/add_member with storage switch:competitive temp.members[0]

