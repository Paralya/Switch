
#> switch:maps/survival/arti_ancient_city/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 2078.87 111.18 -11895.88 rotated 149.97 6.33 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Big Ancient City",subtitle:"Arti",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

