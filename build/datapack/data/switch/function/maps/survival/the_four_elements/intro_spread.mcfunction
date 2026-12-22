
#> switch:maps/survival/the_four_elements/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 10089.76 125.47 -7991.57 rotated 38.5 32.3 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"The Four Elements",subtitle:"Stoupy, Fanto Vakkin",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

