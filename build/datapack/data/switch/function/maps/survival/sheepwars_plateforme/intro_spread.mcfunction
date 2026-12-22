
#> switch:maps/survival/sheepwars_plateforme/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -9980.36 143.02 59.82 rotated 224.84 29.75 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Sheepwars Plateforme",subtitle:"Team Sylnia",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

