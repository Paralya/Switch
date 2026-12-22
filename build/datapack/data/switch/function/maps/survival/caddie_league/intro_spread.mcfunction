
#> switch:maps/survival/caddie_league/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -3849.44 122.89 6061.38 rotated 308.06 13.02 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Caddie League",subtitle:"Oraclette, math730 (Survisland)",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

