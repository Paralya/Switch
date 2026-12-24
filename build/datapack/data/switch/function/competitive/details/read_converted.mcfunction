
#> switch:competitive/details/read_converted
#
# @executed	as @e[type=text_display,tag=switch.details.number]
#
# @within	switch:competitive/details/add_converted with storage switch:competitive temp
#
# @args		group (unknown)
#

$scoreboard players operation #gain switch.competitive = #group_$(group) switch.competitive.converted

