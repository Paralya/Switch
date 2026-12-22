
#> switch:competitive/topaz/convert_point
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/topaz/convert
#			switch:competitive/topaz/convert_point
#

function switch:competitive/topaz/price
execute if score #topaz switch.competitive < #price switch.competitive run return 0
scoreboard players operation #topaz switch.competitive -= #price switch.competitive
scoreboard players add #bought switch.competitive 1
scoreboard players add #converted switch.competitive 1
function switch:competitive/topaz/convert_point

