
#> switch:competitive/points/read_total
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/final_title with storage switch:competitive temp
#
# @args		group (unknown)
#

$execute store result score #my_total switch.competitive run scoreboard players get #group_$(group) switch.competitive.points

