
#> switch:maps/survival/arti_box/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 10015.55 111.0 -3962.39 rotated 215.49 22.17 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Arti Box",subtitle:"Arti",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

