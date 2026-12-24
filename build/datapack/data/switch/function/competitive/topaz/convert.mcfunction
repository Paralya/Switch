
#> switch:competitive/topaz/convert
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/topaz/convert_all {group:1}
#			switch:competitive/topaz/convert_all {group:2}
#			switch:competitive/topaz/convert_all {group:3}
#			switch:competitive/topaz/convert_all {group:4}
#			switch:competitive/topaz/convert_all {group:5}
#			switch:competitive/topaz/convert_all {group:6}
#			switch:competitive/topaz/convert_all {group:7}
#			switch:competitive/topaz/convert_all {group:8}
#			switch:competitive/topaz/convert_all {group:9}
#			switch:competitive/topaz/convert_all {group:10}
#			switch:competitive/topaz/convert_all {group:11}
#			switch:competitive/topaz/convert_all {group:12}
#			switch:competitive/topaz/convert_all {group:13}
#			switch:competitive/topaz/convert_all {group:14}
#			switch:competitive/topaz/convert_all {group:15}
#			switch:competitive/topaz/convert_all {group:16}
#			switch:competitive/topaz/convert_all {group:17}
#			switch:competitive/topaz/convert_all {group:18}
#			switch:competitive/topaz/convert_all {group:19}
#			switch:competitive/topaz/convert_all {group:20}
#			switch:competitive/topaz/convert_all {group:21}
#			switch:competitive/topaz/convert_all {group:22}
#			switch:competitive/topaz/convert_all {group:23}
#			switch:competitive/topaz/convert_all {group:24}
#
# @args		group (int)
#

$scoreboard players set #group switch.competitive $(group)
$function switch:competitive/topaz/read_group {group:$(group)}
scoreboard players operation #had switch.competitive = #topaz switch.competitive
scoreboard players set #converted switch.competitive 0
function switch:competitive/topaz/convert_point

$scoreboard players operation #group_$(group) switch.competitive.points += #converted switch.competitive
$scoreboard players operation #group_$(group) switch.competitive.converted = #converted switch.competitive
$scoreboard players operation #group_$(group) switch.competitive.topaz = #topaz switch.competitive
$scoreboard players operation #group_$(group) switch.competitive.bought = #bought switch.competitive
data modify storage switch:competitive temp.unit set value "points"
execute if score #converted switch.competitive matches ..1 run data modify storage switch:competitive temp.unit set value "point"
tellraw @a[tag=!detached,predicate=switch:competitive/same_group,scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Il restait ", {"score": {"name": "#had", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}, " à votre groupe : +", {"score": {"name": "#converted", "objective": "switch.competitive"}, "color": "#FFE60A"}, " ", {"nbt": "temp.unit", "storage": "switch:competitive", "interpret": true}]
tellraw @a[tag=!detached,predicate=switch:competitive/same_group,scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Your group had ", {"score": {"name": "#had", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}, " left: +", {"score": {"name": "#converted", "objective": "switch.competitive"}, "color": "#FFE60A"}, " ", {"nbt": "temp.unit", "storage": "switch:competitive", "interpret": true}]

