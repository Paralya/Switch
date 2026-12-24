
#> switch:maps/survival/pitchout_1/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 2081.19 117.69 65.08 rotated 114.72 15.66 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Wet Wood Dome",subtitle:"Stoupy, Akaeru",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

