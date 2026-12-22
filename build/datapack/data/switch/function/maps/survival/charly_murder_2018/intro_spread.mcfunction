
#> switch:maps/survival/charly_murder_2018/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -7981.9 116.2 10022.19 rotated -45.4 10.71 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"MurderUHC House (2018)",subtitle:"Charly",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

