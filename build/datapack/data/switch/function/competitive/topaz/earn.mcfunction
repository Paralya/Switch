
#> switch:competitive/topaz/earn
#
# @within	switch:competitive/topaz/gain {group:1}
#			switch:competitive/topaz/gain {group:2}
#			switch:competitive/topaz/gain {group:3}
#			switch:competitive/topaz/gain {group:4}
#			switch:competitive/topaz/gain {group:5}
#			switch:competitive/topaz/gain {group:6}
#			switch:competitive/topaz/gain {group:7}
#			switch:competitive/topaz/gain {group:8}
#			switch:competitive/topaz/gain {group:9}
#			switch:competitive/topaz/gain {group:10}
#			switch:competitive/topaz/gain {group:11}
#			switch:competitive/topaz/gain {group:12}
#			switch:competitive/topaz/gain {group:13}
#			switch:competitive/topaz/gain {group:14}
#			switch:competitive/topaz/gain {group:15}
#			switch:competitive/topaz/gain {group:16}
#			switch:competitive/topaz/gain {group:17}
#			switch:competitive/topaz/gain {group:18}
#			switch:competitive/topaz/gain {group:19}
#			switch:competitive/topaz/gain {group:20}
#			switch:competitive/topaz/gain {group:21}
#			switch:competitive/topaz/gain {group:22}
#			switch:competitive/topaz/gain {group:23}
#			switch:competitive/topaz/gain {group:24}
#
# @args		group (int)
#

scoreboard players set #gain switch.competitive 5
$execute if score #group_$(group) switch.competitive.points <= #threshold switch.competitive run scoreboard players add #gain switch.competitive 3
$scoreboard players operation #group_$(group) switch.competitive.topaz += #gain switch.competitive
$scoreboard players operation #group_$(group) switch.competitive.gift = #group_$(group) switch.competitive.topaz
$scoreboard players operation #group_$(group) switch.competitive.gift /= #4 switch.data
$scoreboard players operation @a[tag=switch.competitive.player,scores={switch.competitive.group=$(group)}] switch.competitive.topaz = #gain switch.competitive

