
#> switch:maps/survival/leather_boots/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 8070.03 137.81 4006.29 rotated 19.81 42.61 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Where're my leather boots?",subtitle:"Stoupy",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

