
#> switch:maps/survival/floating_island/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -7949.91 158.37 65.73 rotated 153.25 19.24 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Floating Island",subtitle:"Tebayai, Lenitra",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

