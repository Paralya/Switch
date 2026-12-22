
#> switch:maps/survival/survival_boat/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -7970.2 115.97 6042.34 rotated -64.0 -11.0 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Survival Boat",subtitle:"Unknown",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

