
#> switch:maps/survival/elza_dual_biomes/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -1963.75 114.4 -11967.41 rotated 122.22 16.4 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Dual Biomes",subtitle:"Elzariia",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

