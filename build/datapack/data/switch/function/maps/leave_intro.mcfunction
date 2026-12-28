
#> switch:maps/leave_intro
#
# @executed	as @a
#
# @within	#cinemalya:v1/signals/on_finish
#			switch:engine/ambiance/remove
#

posteffect remove @s switch:intro/bars_close
posteffect remove @s switch:intro/bars
posteffect remove @s switch:intro/bars_open
tag @s remove switch.in_map_intro

