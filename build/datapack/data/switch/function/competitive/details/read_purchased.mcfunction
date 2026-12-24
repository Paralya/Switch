
#> switch:competitive/details/read_purchased
#
# @executed	as @e[type=text_display,tag=switch.details.number]
#
# @within	switch:competitive/details/add_purchased with storage switch:competitive temp
#
# @args		group (unknown)
#

$scoreboard players operation #gain switch.competitive = #group_$(group) switch.competitive.purchased

