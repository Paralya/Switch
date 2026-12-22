
#> switch:maps/survival/nature_house/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -7975.35 109.7 4051.82 rotated 211.71 1.41 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Nature House",subtitle:"Unknown",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

