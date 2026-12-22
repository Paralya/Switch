
#> switch:maps/survival/sheepwars_ilots/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -11920.23 153.74 -1921.7 rotated 117.12 29.01 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Sheepwars Ilots",subtitle:"Team Sylnia",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

