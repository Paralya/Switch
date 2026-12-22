
#> switch:competitive/reveal/rows/slide
#
# @executed	in switch:competitive
#
# @within	switch:competitive/reveal/rows/move with storage switch:competitive temp.move
#
# @args		slot (unknown)
#			rise (unknown)
#

$execute as @e[tag=switch.reveal.row_$(slot)] at @s run tp @s ~ ~$(rise) ~

