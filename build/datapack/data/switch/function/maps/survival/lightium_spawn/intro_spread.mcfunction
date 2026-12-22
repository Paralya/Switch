
#> switch:maps/survival/lightium_spawn/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -9926.86 117.71 -1945.88 rotated 28.31 19.57 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Lightium Spawn",subtitle:"Ikinox, Stoupy, ?",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

