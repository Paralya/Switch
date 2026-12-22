
#> switch:maps/survival/jn_nature_box/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 29.82 124.07 10024.58 rotated 304.79 5.6 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Nature Box",subtitle:"Cala (JustNoob)",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

