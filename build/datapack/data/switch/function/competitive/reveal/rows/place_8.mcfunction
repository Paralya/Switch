
#> switch:competitive/reveal/rows/place_8
#
# @within	switch:competitive/reveal/rows/place with storage switch:competitive temp.pose
#
# @args		slot (unknown)
#			drop (unknown)
#

$execute as @e[tag=switch.reveal.row_$(slot)] at @s positioned ~ 112.85 ~ run tp @s ~ ~$(drop) ~

