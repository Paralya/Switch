
#> switch:maps/survival/switch_space/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 44.38 127.17 99.81 rotated 151.06 28.47 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Switch Space",subtitle:"Stoupy and Switch community",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

