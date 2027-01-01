
#> switch:competitive/group/trim_group
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/group/trim {group:1}
#			switch:competitive/group/trim {group:2}
#			switch:competitive/group/trim {group:3}
#			switch:competitive/group/trim {group:4}
#			switch:competitive/group/trim {group:5}
#			switch:competitive/group/trim {group:6}
#			switch:competitive/group/trim {group:7}
#			switch:competitive/group/trim {group:8}
#			switch:competitive/group/trim {group:9}
#			switch:competitive/group/trim {group:10}
#			switch:competitive/group/trim {group:11}
#			switch:competitive/group/trim {group:12}
#			switch:competitive/group/trim {group:13}
#			switch:competitive/group/trim {group:14}
#			switch:competitive/group/trim {group:15}
#			switch:competitive/group/trim {group:16}
#			switch:competitive/group/trim {group:17}
#			switch:competitive/group/trim {group:18}
#			switch:competitive/group/trim {group:19}
#			switch:competitive/group/trim {group:20}
#			switch:competitive/group/trim {group:21}
#			switch:competitive/group/trim {group:22}
#			switch:competitive/group/trim {group:23}
#			switch:competitive/group/trim {group:24}
#			switch:competitive/group/trim_group {group:$(group)}
#
# @args		group (int)
#

data modify storage switch:competitive temp.members set value []
$data modify storage switch:competitive temp.members append from storage switch:competitive members[{group:$(group)}]
execute store result score #members switch.competitive if data storage switch:competitive temp.members[]
execute unless score #members switch.competitive > #size switch.competitive run return 0
function switch:competitive/group/remove_member with storage switch:competitive temp.members[-1]
$function switch:competitive/group/trim_group {group:$(group)}

