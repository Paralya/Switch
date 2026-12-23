
#> switch:competitive/dialog/players/add_member
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/dialog/players/next_member with storage switch:competitive temp.members[0]
#
# @args		name (unknown)
#			group (unknown)
#			id (unknown)
#

$data modify storage switch:competitive temp.button set value {name:"$(name)",detail:""}
data modify storage switch:competitive temp.button.color set from storage switch:competitive temp.color
$execute if score @s switch.lang matches 0 run execute if score #size switch.competitive matches 2.. run data modify storage switch:competitive temp.button.detail set from storage switch:competitive groups.$(group).fr
$execute if score @s switch.lang matches 1 run execute if score #size switch.competitive matches 2.. run data modify storage switch:competitive temp.button.detail set from storage switch:competitive groups.$(group).en
$scoreboard players set #trigger switch.competitive $(id)
execute store result storage switch:competitive temp.button.trigger int 1 run scoreboard players operation #trigger switch.competitive += #base switch.competitive
function switch:competitive/dialog/players/add_button with storage switch:competitive temp.button

