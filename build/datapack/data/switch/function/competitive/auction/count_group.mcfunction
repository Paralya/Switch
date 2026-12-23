
#> switch:competitive/auction/count_group
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/auction/is_due {group:1}
#			switch:competitive/auction/is_due {group:2}
#			switch:competitive/auction/is_due {group:3}
#			switch:competitive/auction/is_due {group:4}
#			switch:competitive/auction/is_due {group:5}
#			switch:competitive/auction/is_due {group:6}
#			switch:competitive/auction/is_due {group:7}
#			switch:competitive/auction/is_due {group:8}
#			switch:competitive/auction/is_due {group:9}
#			switch:competitive/auction/is_due {group:10}
#			switch:competitive/auction/is_due {group:11}
#			switch:competitive/auction/is_due {group:12}
#			switch:competitive/auction/is_due {group:13}
#			switch:competitive/auction/is_due {group:14}
#			switch:competitive/auction/is_due {group:15}
#			switch:competitive/auction/is_due {group:16}
#			switch:competitive/auction/is_due {group:17}
#			switch:competitive/auction/is_due {group:18}
#			switch:competitive/auction/is_due {group:19}
#			switch:competitive/auction/is_due {group:20}
#			switch:competitive/auction/is_due {group:21}
#			switch:competitive/auction/is_due {group:22}
#			switch:competitive/auction/is_due {group:23}
#			switch:competitive/auction/is_due {group:24}
#
# @args		group (int)
#

scoreboard players add #bidders switch.competitive 1
$execute if score #group_$(group) switch.competitive.topaz matches 5.. run scoreboard players add #able switch.competitive 1

