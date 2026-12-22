
#> switch:maps/open_bars
#
# @within	#cinemalya:v1/signals/on_waypoint
#

execute store success score #had_bars switch.data run posteffect remove @s switch:intro/bars
execute if score #had_bars switch.data matches 1 run posteffect add @s switch:intro/bars_open

