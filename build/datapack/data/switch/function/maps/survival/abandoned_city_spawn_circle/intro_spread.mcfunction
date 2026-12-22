
#> switch:maps/survival/abandoned_city_spawn_circle/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -5930.21 128.06 4063.05 rotated 124.76 23.65 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Abandoned City Spawn Circle",subtitle:"Viator",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

