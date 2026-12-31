
#> switch:modes/snowball_painter/impact/remember_motion
#
# @executed	as @e[type=snowball,tag=switch.marker]
#
# @within	switch:modes/snowball_painter/tick [ as @e[type=snowball,tag=switch.marker] ]
#

data modify storage switch:temp painter.motion set from entity @s Motion
execute on passengers run data modify entity @s data.motion set from storage switch:temp painter.motion

