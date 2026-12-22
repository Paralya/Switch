
#> switch:maps/survival/dk_mountain/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 6436.23 115.6 -4849.36 rotated 77.75 -9.25 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"DK Mountain",subtitle:"Flamingosaurus & co",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

