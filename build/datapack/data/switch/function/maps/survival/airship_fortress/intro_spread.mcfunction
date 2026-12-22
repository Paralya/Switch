
#> switch:maps/survival/airship_fortress/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 7211.54 136.59 -5007.78 rotated 234.26 21.17 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Airship Fortress",subtitle:"Flamingosaurus & co",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

