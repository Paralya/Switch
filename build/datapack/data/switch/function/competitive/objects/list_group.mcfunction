
#> switch:competitive/objects/list_group
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/objects/list_groups {group:1}
#			switch:competitive/objects/list_groups {group:2}
#			switch:competitive/objects/list_groups {group:3}
#			switch:competitive/objects/list_groups {group:4}
#			switch:competitive/objects/list_groups {group:5}
#			switch:competitive/objects/list_groups {group:6}
#			switch:competitive/objects/list_groups {group:7}
#			switch:competitive/objects/list_groups {group:8}
#			switch:competitive/objects/list_groups {group:9}
#			switch:competitive/objects/list_groups {group:10}
#			switch:competitive/objects/list_groups {group:11}
#			switch:competitive/objects/list_groups {group:12}
#			switch:competitive/objects/list_groups {group:13}
#			switch:competitive/objects/list_groups {group:14}
#			switch:competitive/objects/list_groups {group:15}
#			switch:competitive/objects/list_groups {group:16}
#			switch:competitive/objects/list_groups {group:17}
#			switch:competitive/objects/list_groups {group:18}
#			switch:competitive/objects/list_groups {group:19}
#			switch:competitive/objects/list_groups {group:20}
#			switch:competitive/objects/list_groups {group:21}
#			switch:competitive/objects/list_groups {group:22}
#			switch:competitive/objects/list_groups {group:23}
#			switch:competitive/objects/list_groups {group:24}
#
# @args		group (int)
#

$data modify storage switch:competitive temp.button set from storage switch:competitive groups.$(group)
data modify storage switch:competitive temp.button.heads set value []
data modify storage switch:competitive temp.members set value []
$data modify storage switch:competitive temp.members append from storage switch:competitive members[{group:$(group)}]
function switch:competitive/objects/add_head with storage switch:competitive temp.members[0]
$scoreboard players set #trigger switch.competitive $(group)
execute store result storage switch:competitive temp.button.trigger int 1 run scoreboard players operation #trigger switch.competitive += #base switch.competitive

data modify storage switch:competitive temp.button.points set value ""
$execute if score #hidden switch.competitive matches 0 store result storage switch:competitive temp.total int 1 run scoreboard players get #group_$(group) switch.competitive.points
execute if score #hidden switch.competitive matches 0 run function switch:competitive/objects/add_total with storage switch:competitive temp
execute if score @s switch.lang matches 0 run data modify storage switch:competitive temp.button.name set from storage switch:competitive temp.button.fr
execute if score @s switch.lang matches 1 run data modify storage switch:competitive temp.button.name set from storage switch:competitive temp.button.en
function switch:competitive/objects/add_group_button with storage switch:competitive temp.button

