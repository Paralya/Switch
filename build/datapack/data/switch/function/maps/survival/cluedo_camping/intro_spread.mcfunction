
#> switch:maps/survival/cluedo_camping/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -3983.05 113.26 -7983.94 rotated -48.03 10.19 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Cluedo Camping",subtitle:"Remelta, Fhara (Survisland)",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

