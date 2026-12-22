
#> switch:competitive/group/leave
#
# @executed	as @a[tag=switch.competitive.moved] & at @s
#
# @within	switch:competitive/group/leave_by_choice
#			switch:competitive/group/draw_if_alone
#			switch:competitive/group/join_lone
#

execute store result storage switch:competitive temp.id int 1 run scoreboard players get @s switch.id
function switch:competitive/group/remove_member with storage switch:competitive temp

