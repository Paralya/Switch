
#> switch:maps/survival/cathedrale_liege/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -1966.01 122.3 -5947.33 rotated 281.5 -4.14 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Cathédrale Saint-Lambert de Liège",subtitle:"Simonay",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

