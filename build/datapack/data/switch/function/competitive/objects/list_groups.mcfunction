
#> switch:competitive/objects/list_groups
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/dialog/choose_theft/main {base:700}
#			switch:competitive/dialog/choose_hex/main {base:750}
#
# @args		base (int)
#

$scoreboard players set #base switch.competitive $(base)
execute if data storage switch:competitive members[{group:1}] unless score @s switch.competitive.group matches 1 run function switch:competitive/objects/list_group {group:1}
execute if data storage switch:competitive members[{group:2}] unless score @s switch.competitive.group matches 2 run function switch:competitive/objects/list_group {group:2}
execute if data storage switch:competitive members[{group:3}] unless score @s switch.competitive.group matches 3 run function switch:competitive/objects/list_group {group:3}
execute if data storage switch:competitive members[{group:4}] unless score @s switch.competitive.group matches 4 run function switch:competitive/objects/list_group {group:4}
execute if data storage switch:competitive members[{group:5}] unless score @s switch.competitive.group matches 5 run function switch:competitive/objects/list_group {group:5}
execute if data storage switch:competitive members[{group:6}] unless score @s switch.competitive.group matches 6 run function switch:competitive/objects/list_group {group:6}
execute if data storage switch:competitive members[{group:7}] unless score @s switch.competitive.group matches 7 run function switch:competitive/objects/list_group {group:7}
execute if data storage switch:competitive members[{group:8}] unless score @s switch.competitive.group matches 8 run function switch:competitive/objects/list_group {group:8}
execute if data storage switch:competitive members[{group:9}] unless score @s switch.competitive.group matches 9 run function switch:competitive/objects/list_group {group:9}
execute if data storage switch:competitive members[{group:10}] unless score @s switch.competitive.group matches 10 run function switch:competitive/objects/list_group {group:10}
execute if data storage switch:competitive members[{group:11}] unless score @s switch.competitive.group matches 11 run function switch:competitive/objects/list_group {group:11}
execute if data storage switch:competitive members[{group:12}] unless score @s switch.competitive.group matches 12 run function switch:competitive/objects/list_group {group:12}
execute if data storage switch:competitive members[{group:13}] unless score @s switch.competitive.group matches 13 run function switch:competitive/objects/list_group {group:13}
execute if data storage switch:competitive members[{group:14}] unless score @s switch.competitive.group matches 14 run function switch:competitive/objects/list_group {group:14}
execute if data storage switch:competitive members[{group:15}] unless score @s switch.competitive.group matches 15 run function switch:competitive/objects/list_group {group:15}
execute if data storage switch:competitive members[{group:16}] unless score @s switch.competitive.group matches 16 run function switch:competitive/objects/list_group {group:16}
execute if data storage switch:competitive members[{group:17}] unless score @s switch.competitive.group matches 17 run function switch:competitive/objects/list_group {group:17}
execute if data storage switch:competitive members[{group:18}] unless score @s switch.competitive.group matches 18 run function switch:competitive/objects/list_group {group:18}
execute if data storage switch:competitive members[{group:19}] unless score @s switch.competitive.group matches 19 run function switch:competitive/objects/list_group {group:19}
execute if data storage switch:competitive members[{group:20}] unless score @s switch.competitive.group matches 20 run function switch:competitive/objects/list_group {group:20}
execute if data storage switch:competitive members[{group:21}] unless score @s switch.competitive.group matches 21 run function switch:competitive/objects/list_group {group:21}
execute if data storage switch:competitive members[{group:22}] unless score @s switch.competitive.group matches 22 run function switch:competitive/objects/list_group {group:22}
execute if data storage switch:competitive members[{group:23}] unless score @s switch.competitive.group matches 23 run function switch:competitive/objects/list_group {group:23}
execute if data storage switch:competitive members[{group:24}] unless score @s switch.competitive.group matches 24 run function switch:competitive/objects/list_group {group:24}

