
#> switch:maps/survival/rainbow_road/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -5908.19 153.07 -5902.24 rotated 129.04 33.23 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Rainbow Road",subtitle:"Flopy",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

