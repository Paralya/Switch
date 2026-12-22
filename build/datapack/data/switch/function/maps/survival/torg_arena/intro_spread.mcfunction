
#> switch:maps/survival/torg_arena/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 8005.4 119.47 8038.56 rotated 280.87 13.76 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Torg Arena",subtitle:"TreekoZ",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

