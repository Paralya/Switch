
#> switch:maps/survival/gg_end_1/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 10085.32 114.43 8111.17 rotated 286.61 19.27 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Back to the overworld",subtitle:"Remelta, Fhara",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

