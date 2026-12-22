
#> switch:maps/survival/fast_circuit/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 6735.83 101.81 -5838.11 rotated 335.12 21.38 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Fast Circuit",subtitle:"Flamingosaurus & co",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

