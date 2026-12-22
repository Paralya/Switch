
#> switch:maps/survival/gg_grass_3/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 10152.54 117.53 8097.18 rotated 23.48 42.02 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Cavy Grass",subtitle:"Remelta, Fhara",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

