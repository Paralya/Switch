
#> switch:maps/survival/ctf_mountains_castles/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -11776.86 192.74 -5961.9 rotated 61.13 21.26 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Vale Castle",subtitle:"Empire War Network, Stoupy",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

