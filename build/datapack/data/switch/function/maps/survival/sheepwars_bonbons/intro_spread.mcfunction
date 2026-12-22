
#> switch:maps/survival/sheepwars_bonbons/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -9936.34 151.66 2088.15 rotated 145.8 29.34 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Sheepwars Bonbons",subtitle:"Team Sylnia",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

