
#> switch:modes/snowball_painter/explode_marker
#
# @executed	as @e[type=marker,tag=switch.marker,predicate=!switch:has_vehicle,sort=random] & at @s
#
# @within	switch:modes/snowball_painter/tick [ as @e[type=marker,tag=switch.marker,predicate=!switch:has_vehicle,sort=random] & at @s ]
#

# Search the player corresponding with the score
execute at @a[tag=!detached] if score @s switch.temp.color = @p switch.temp.color run tag @p add switch.temp

# Reach the wall: the marker is where the snowball was one tick before it burst, up to 2 blocks away
data modify storage switch:temp painter.motion set from entity @s data.motion
data modify storage switch:temp painter.x set from storage switch:temp painter.motion[0]
data modify storage switch:temp painter.y set from storage switch:temp painter.motion[1]
data modify storage switch:temp painter.z set from storage switch:temp painter.motion[2]
scoreboard players set #steps switch.data 20
function switch:modes/snowball_painter/impact/aim with storage switch:temp painter

# Fill the area with the color (3x3x3)
scoreboard players operation #new_color switch.data = @s switch.temp.color
function switch:modes/snowball_painter/color/find_block
execute at @s positioned ~1 ~1 ~1 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute at @s positioned ~1 ~1 ~0 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute at @s positioned ~1 ~1 ~-1 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute at @s positioned ~1 ~0 ~1 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute at @s positioned ~1 ~0 ~0 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute at @s positioned ~1 ~0 ~-1 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute at @s positioned ~1 ~-1 ~1 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute at @s positioned ~1 ~-1 ~0 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute at @s positioned ~1 ~-1 ~-1 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute at @s positioned ~0 ~1 ~1 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute at @s positioned ~0 ~1 ~0 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute at @s positioned ~0 ~1 ~-1 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute at @s positioned ~0 ~0 ~1 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute at @s positioned ~0 ~0 ~0 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute at @s positioned ~0 ~0 ~-1 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute at @s positioned ~0 ~-1 ~1 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute at @s positioned ~0 ~-1 ~0 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute at @s positioned ~0 ~-1 ~-1 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute at @s positioned ~-1 ~1 ~1 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute at @s positioned ~-1 ~1 ~0 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute at @s positioned ~-1 ~1 ~-1 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute at @s positioned ~-1 ~0 ~1 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute at @s positioned ~-1 ~0 ~0 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute at @s positioned ~-1 ~0 ~-1 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute at @s positioned ~-1 ~-1 ~1 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute at @s positioned ~-1 ~-1 ~0 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter
execute at @s positioned ~-1 ~-1 ~-1 if block ~ ~ ~ #switch:snowball_painter run function switch:modes/snowball_painter/color/place with storage switch:temp painter

# Remove the temp tag
tag @a[tag=!detached,tag=switch.temp] remove switch.temp

# Kill marker
kill @s

