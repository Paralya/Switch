
#> switch:maps/survival/gg_ice_1/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 10091.13 104.51 8091.09 rotated 213.64 15.99 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Icy Rage",subtitle:"Remelta, Fhara",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

