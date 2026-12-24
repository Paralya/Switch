
#> switch:competitive/details/measure_group
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/details/measure {group:1}
#			switch:competitive/details/measure {group:2}
#			switch:competitive/details/measure {group:3}
#			switch:competitive/details/measure {group:4}
#			switch:competitive/details/measure {group:5}
#			switch:competitive/details/measure {group:6}
#			switch:competitive/details/measure {group:7}
#			switch:competitive/details/measure {group:8}
#			switch:competitive/details/measure {group:9}
#			switch:competitive/details/measure {group:10}
#			switch:competitive/details/measure {group:11}
#			switch:competitive/details/measure {group:12}
#			switch:competitive/details/measure {group:13}
#			switch:competitive/details/measure {group:14}
#			switch:competitive/details/measure {group:15}
#			switch:competitive/details/measure {group:16}
#			switch:competitive/details/measure {group:17}
#			switch:competitive/details/measure {group:18}
#			switch:competitive/details/measure {group:19}
#			switch:competitive/details/measure {group:20}
#			switch:competitive/details/measure {group:21}
#			switch:competitive/details/measure {group:22}
#			switch:competitive/details/measure {group:23}
#			switch:competitive/details/measure {group:24}
#
# @args		group (int)
#

$scoreboard players operation #group_$(group) switch.competitive.purchased = #group_$(group) switch.competitive.bought
$scoreboard players operation #group_$(group) switch.competitive.purchased -= #group_$(group) switch.competitive.converted
scoreboard players set #sum switch.competitive 0
$scoreboard players operation #sum switch.competitive += #group_$(group) switch.competitive.won
$scoreboard players operation #sum switch.competitive += #group_$(group) switch.competitive.taken
$scoreboard players operation #sum switch.competitive += #group_$(group) switch.competitive.purchased
$scoreboard players operation #sum switch.competitive += #group_$(group) switch.competitive.converted
scoreboard players operation #peak switch.competitive > #sum switch.competitive
$scoreboard players operation #any_won switch.competitive > #group_$(group) switch.competitive.won
$scoreboard players operation #any_taken switch.competitive > #group_$(group) switch.competitive.taken
$scoreboard players operation #any_purchased switch.competitive > #group_$(group) switch.competitive.purchased
$scoreboard players operation #any_converted switch.competitive > #group_$(group) switch.competitive.converted
$scoreboard players operation #any_lost switch.competitive > #group_$(group) switch.competitive.lost

