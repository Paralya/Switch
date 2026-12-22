
#> switch:maps/survival/gg_volcano/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 10126.4 106.2 8041.21 rotated -129.68 8.56 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Volcany-chan",subtitle:"Remelta, Fhara, Oraclette",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

