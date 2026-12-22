
#> switch:maps/survival/gg_temple/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 10120.78 105.87 8004.26 rotated 40.35 17.71 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Temple des Dieux",subtitle:"Remelta, Fhara, Oraclette",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

