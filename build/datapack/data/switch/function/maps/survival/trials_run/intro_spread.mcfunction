
#> switch:maps/survival/trials_run/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 4079.71 177.88 8203.42 rotated 203.27 -1.21 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Trials Run",subtitle:"JulDragonne, Fannne",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

