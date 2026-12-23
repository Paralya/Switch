
#> switch:competitive/reveal/rows/place_5
#
# @within	switch:competitive/reveal/rows/place with storage switch:competitive temp.pose
#
# @args		slot (unknown)
#			drop (unknown)
#

$execute as @e[tag=switch.reveal.row_$(slot)] at @s positioned ~ 112.55 ~ run tp @s ~ ~$(drop) ~

