
#> switch:competitive/details/read_color
#
# @executed	as @e[type=text_display,tag=switch.details.number]
#
# @within	switch:competitive/details/conclude with storage switch:competitive temp
#
# @args		group (unknown)
#

$data modify storage switch:competitive temp.color set from storage switch:competitive temp.rows[{group:$(group)}].color

