
#> switch:maps/survival/stardust_prison/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -1906.98 125.28 -9860.18 rotated 152.83 16.65 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Stardust Prison",subtitle:"Stoupy, Jugou2",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

