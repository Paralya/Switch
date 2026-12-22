
#> switch:maps/survival/remelta_cluedo/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 10027.17 107.72 -5973.89 rotated -62.95 -1.9 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Cluedo",subtitle:"Remelta",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

