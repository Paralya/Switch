
#> switch:maps/survival/nuketown/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -3912.83 117.13 8105.28 rotated 243.59 15.91 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Nuketown",subtitle:"Qiuye, Cube Horizon",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

