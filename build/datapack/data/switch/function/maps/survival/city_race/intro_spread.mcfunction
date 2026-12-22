
#> switch:maps/survival/city_race/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 6411.31 172.04 -5805.9 rotated 300.0 38.94 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"City Race",subtitle:"Flamingosaurus & co",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

