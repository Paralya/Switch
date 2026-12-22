
#> switch:maps/survival/la_juste_recette/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 28.66 121.76 -7987.34 rotated -33.08 9.83 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"La Juste Recette",subtitle:"M4TOUW (Survisland)",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

