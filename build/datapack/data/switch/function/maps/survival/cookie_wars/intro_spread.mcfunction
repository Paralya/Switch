
#> switch:maps/survival/cookie_wars/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -7751.88 141.36 -1770.33 rotated 118.87 30.35 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Cookie Wars",subtitle:"Stoupy, Arobaze",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

