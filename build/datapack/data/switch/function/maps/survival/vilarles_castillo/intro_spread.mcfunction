
#> switch:maps/survival/vilarles_castillo/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -7946.23 175.12 -7833.53 rotated -158.81 15.64 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Castillo",subtitle:"Vilarles",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

