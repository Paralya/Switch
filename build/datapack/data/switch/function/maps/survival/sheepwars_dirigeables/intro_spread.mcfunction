
#> switch:maps/survival/sheepwars_dirigeables/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -9910.64 159.74 -7943.44 rotated 99.07 15.33 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Sheepwars Dirigeables",subtitle:"Epicube, Unknown",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

