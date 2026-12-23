
#> switch:competitive/objects/settle_group
#
# @within	switch:competitive/objects/settle {group:1}
#			switch:competitive/objects/settle {group:2}
#			switch:competitive/objects/settle {group:3}
#			switch:competitive/objects/settle {group:4}
#			switch:competitive/objects/settle {group:5}
#			switch:competitive/objects/settle {group:6}
#			switch:competitive/objects/settle {group:7}
#			switch:competitive/objects/settle {group:8}
#			switch:competitive/objects/settle {group:9}
#			switch:competitive/objects/settle {group:10}
#			switch:competitive/objects/settle {group:11}
#			switch:competitive/objects/settle {group:12}
#			switch:competitive/objects/settle {group:13}
#			switch:competitive/objects/settle {group:14}
#			switch:competitive/objects/settle {group:15}
#			switch:competitive/objects/settle {group:16}
#			switch:competitive/objects/settle {group:17}
#			switch:competitive/objects/settle {group:18}
#			switch:competitive/objects/settle {group:19}
#			switch:competitive/objects/settle {group:20}
#			switch:competitive/objects/settle {group:21}
#			switch:competitive/objects/settle {group:22}
#			switch:competitive/objects/settle {group:23}
#			switch:competitive/objects/settle {group:24}
#
# @args		group (int)
#

$execute if score #group_$(group) switch.competitive.blessed matches 1.. run scoreboard players set #bless_result_$(group) switch.competitive 1
$execute if score #group_$(group) switch.competitive.blessed matches 1.. run scoreboard players remove #group_$(group) switch.competitive.blessed 1
$execute if score #group_$(group) switch.competitive.hexed matches 1.. run function switch:competitive/objects/settle_hex {group:$(group)}

