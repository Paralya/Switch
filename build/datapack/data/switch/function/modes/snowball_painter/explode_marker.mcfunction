
#> switch:modes/snowball_painter/explode_marker
#
# @executed	as @e[type=marker,tag=switch.marker,predicate=!switch:has_vehicle,sort=random] & at @s
#
# @within	switch:modes/snowball_painter/tick [ as @e[type=marker,tag=switch.marker,predicate=!switch:has_vehicle,sort=random] & at @s ]
#

# Search the player corresponding with the score
execute at @a[tag=!detached] if score @s switch.temp.color = @p switch.temp.color run tag @p add switch.temp

# Fill the area with the color (3x3x3)
scoreboard players operation #new_color switch.data = @s switch.temp.color
function switch:modes/snowball_painter/color/find_block
execute positioned ~1 ~1 ~1 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute positioned ~1 ~1 ~0 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute positioned ~1 ~1 ~-1 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute positioned ~1 ~0 ~1 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute positioned ~1 ~0 ~0 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute positioned ~1 ~0 ~-1 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute positioned ~1 ~-1 ~1 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute positioned ~1 ~-1 ~0 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute positioned ~1 ~-1 ~-1 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute positioned ~0 ~1 ~1 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute positioned ~0 ~1 ~0 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute positioned ~0 ~1 ~-1 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute positioned ~0 ~0 ~1 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute positioned ~0 ~0 ~0 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute positioned ~0 ~0 ~-1 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute positioned ~0 ~-1 ~1 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute positioned ~0 ~-1 ~0 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute positioned ~0 ~-1 ~-1 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute positioned ~-1 ~1 ~1 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute positioned ~-1 ~1 ~0 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute positioned ~-1 ~1 ~-1 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute positioned ~-1 ~0 ~1 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute positioned ~-1 ~0 ~0 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute positioned ~-1 ~0 ~-1 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute positioned ~-1 ~-1 ~1 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute positioned ~-1 ~-1 ~0 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute positioned ~-1 ~-1 ~-1 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter

# Remove the temp tag
tag @a[tag=!detached,tag=switch.temp] remove switch.temp

# Kill marker
kill @s

