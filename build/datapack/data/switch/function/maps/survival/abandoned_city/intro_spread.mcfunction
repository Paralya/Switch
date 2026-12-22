
#> switch:maps/survival/abandoned_city/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 8635.21 96.01 -1226.02 rotated 153.77 26.87 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Abandoned City",subtitle:"Viator",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

