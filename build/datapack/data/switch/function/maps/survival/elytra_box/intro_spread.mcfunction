
#> switch:maps/survival/elytra_box/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 1997.26 158.5 -3996.24 rotated 336.92 44.65 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Elytra Box",subtitle:"scartvol (Survisland)",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

