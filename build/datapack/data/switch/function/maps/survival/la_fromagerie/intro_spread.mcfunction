
#> switch:maps/survival/la_fromagerie/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 4066.84 116.31 -7910.31 rotated 137.63 -2.56 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"La Fromagerie",subtitle:"Fhara, Fashion, M4TOUW (Survisland)",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

