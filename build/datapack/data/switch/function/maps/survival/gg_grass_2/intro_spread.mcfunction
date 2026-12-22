
#> switch:maps/survival/gg_grass_2/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 10029.73 104.77 8004.04 rotated 25.3 25.29 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Bridgy Grass",subtitle:"Remelta, Fhara",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

