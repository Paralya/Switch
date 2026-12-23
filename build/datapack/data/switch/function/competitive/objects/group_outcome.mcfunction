
#> switch:competitive/objects/group_outcome
#
# @within	switch:competitive/objects/outcomes {group:1}
#			switch:competitive/objects/outcomes {group:2}
#			switch:competitive/objects/outcomes {group:3}
#			switch:competitive/objects/outcomes {group:4}
#			switch:competitive/objects/outcomes {group:5}
#			switch:competitive/objects/outcomes {group:6}
#			switch:competitive/objects/outcomes {group:7}
#			switch:competitive/objects/outcomes {group:8}
#			switch:competitive/objects/outcomes {group:9}
#			switch:competitive/objects/outcomes {group:10}
#			switch:competitive/objects/outcomes {group:11}
#			switch:competitive/objects/outcomes {group:12}
#			switch:competitive/objects/outcomes {group:13}
#			switch:competitive/objects/outcomes {group:14}
#			switch:competitive/objects/outcomes {group:15}
#			switch:competitive/objects/outcomes {group:16}
#			switch:competitive/objects/outcomes {group:17}
#			switch:competitive/objects/outcomes {group:18}
#			switch:competitive/objects/outcomes {group:19}
#			switch:competitive/objects/outcomes {group:20}
#			switch:competitive/objects/outcomes {group:21}
#			switch:competitive/objects/outcomes {group:22}
#			switch:competitive/objects/outcomes {group:23}
#			switch:competitive/objects/outcomes {group:24}
#
# @args		group (int)
#

$scoreboard players set #group_$(group) switch.competitive.outcome 0
$scoreboard players operation #group_$(group) switch.competitive.outcome > @a[tag=switch.competitive.player,scores={switch.competitive.group=$(group)}] switch.competitive.outcome

# A blessing ends at a defeat, before the points are multiplied
$execute if score #group_$(group) switch.competitive.blessed matches 1.. if score #group_$(group) switch.competitive.outcome matches 0 run scoreboard players set #bless_result_$(group) switch.competitive 2
$execute if score #bless_result_$(group) switch.competitive matches 2 run scoreboard players set #group_$(group) switch.competitive.blessed 0

