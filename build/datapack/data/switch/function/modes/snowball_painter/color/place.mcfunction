
#> switch:modes/snowball_painter/color/place
#
# @executed	at @s & positioned ~1 ~1 ~1
#
# @within	switch:modes/snowball_painter/explode_marker with storage switch:temp painter [ at @s & positioned ~1 ~1 ~1 ]
#			switch:modes/snowball_painter/explode_marker with storage switch:temp painter [ at @s & positioned ~1 ~1 ~0 ]
#			switch:modes/snowball_painter/explode_marker with storage switch:temp painter [ at @s & positioned ~1 ~1 ~-1 ]
#			switch:modes/snowball_painter/explode_marker with storage switch:temp painter [ at @s & positioned ~1 ~0 ~1 ]
#			switch:modes/snowball_painter/explode_marker with storage switch:temp painter [ at @s & positioned ~1 ~0 ~0 ]
#			switch:modes/snowball_painter/explode_marker with storage switch:temp painter [ at @s & positioned ~1 ~0 ~-1 ]
#			switch:modes/snowball_painter/explode_marker with storage switch:temp painter [ at @s & positioned ~1 ~-1 ~1 ]
#			switch:modes/snowball_painter/explode_marker with storage switch:temp painter [ at @s & positioned ~1 ~-1 ~0 ]
#			switch:modes/snowball_painter/explode_marker with storage switch:temp painter [ at @s & positioned ~1 ~-1 ~-1 ]
#			switch:modes/snowball_painter/explode_marker with storage switch:temp painter [ at @s & positioned ~0 ~1 ~1 ]
#			switch:modes/snowball_painter/explode_marker with storage switch:temp painter [ at @s & positioned ~0 ~1 ~0 ]
#			switch:modes/snowball_painter/explode_marker with storage switch:temp painter [ at @s & positioned ~0 ~1 ~-1 ]
#			switch:modes/snowball_painter/explode_marker with storage switch:temp painter [ at @s & positioned ~0 ~0 ~1 ]
#			switch:modes/snowball_painter/explode_marker with storage switch:temp painter [ at @s & positioned ~0 ~0 ~0 ]
#			switch:modes/snowball_painter/explode_marker with storage switch:temp painter [ at @s & positioned ~0 ~0 ~-1 ]
#			switch:modes/snowball_painter/explode_marker with storage switch:temp painter [ at @s & positioned ~0 ~-1 ~1 ]
#			switch:modes/snowball_painter/explode_marker with storage switch:temp painter [ at @s & positioned ~0 ~-1 ~0 ]
#			switch:modes/snowball_painter/explode_marker with storage switch:temp painter [ at @s & positioned ~0 ~-1 ~-1 ]
#			switch:modes/snowball_painter/explode_marker with storage switch:temp painter [ at @s & positioned ~-1 ~1 ~1 ]
#			switch:modes/snowball_painter/explode_marker with storage switch:temp painter [ at @s & positioned ~-1 ~1 ~0 ]
#			switch:modes/snowball_painter/explode_marker with storage switch:temp painter [ at @s & positioned ~-1 ~1 ~-1 ]
#			switch:modes/snowball_painter/explode_marker with storage switch:temp painter [ at @s & positioned ~-1 ~0 ~1 ]
#			switch:modes/snowball_painter/explode_marker with storage switch:temp painter [ at @s & positioned ~-1 ~0 ~0 ]
#			switch:modes/snowball_painter/explode_marker with storage switch:temp painter [ at @s & positioned ~-1 ~0 ~-1 ]
#			switch:modes/snowball_painter/explode_marker with storage switch:temp painter [ at @s & positioned ~-1 ~-1 ~1 ]
#			switch:modes/snowball_painter/explode_marker with storage switch:temp painter [ at @s & positioned ~-1 ~-1 ~0 ]
#			switch:modes/snowball_painter/explode_marker with storage switch:temp painter [ at @s & positioned ~-1 ~-1 ~-1 ]
#
# @args		block (unknown)
#

$execute if block ~ ~ ~ $(block) run return 0
scoreboard players add @p[tag=switch.temp] switch.temp.points 1
function switch:modes/snowball_painter/color/remove_point_to_old_color
$setblock ~ ~ ~ $(block)

