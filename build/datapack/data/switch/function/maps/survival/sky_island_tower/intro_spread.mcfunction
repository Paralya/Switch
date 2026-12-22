
#> switch:maps/survival/sky_island_tower/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -7973.12 171.22 8099.86 rotated -155.14 14.42 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Sky Island Tower",subtitle:"Unknown",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

