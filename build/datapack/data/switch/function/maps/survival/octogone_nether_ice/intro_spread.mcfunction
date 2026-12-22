
#> switch:maps/survival/octogone_nether_ice/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 8031.22 132.41 -11956.85 rotated -104.97 13.1 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Octogone Nether Ice",subtitle:"Stoupy, TreekoZ",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

