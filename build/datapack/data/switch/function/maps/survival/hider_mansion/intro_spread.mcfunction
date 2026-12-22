
#> switch:maps/survival/hider_mansion/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -1847.26 114.7 8047.07 rotated 60.38 -5.03 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Hider Mansion",subtitle:"?, Oraclette, math730 (Survisland)",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

