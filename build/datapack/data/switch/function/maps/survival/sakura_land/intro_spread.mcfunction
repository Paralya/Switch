
#> switch:maps/survival/sakura_land/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 6508.7 106.79 -5302.01 rotated 357.56 -9.98 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Sakura Land",subtitle:"Flamingosaurus & co",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

