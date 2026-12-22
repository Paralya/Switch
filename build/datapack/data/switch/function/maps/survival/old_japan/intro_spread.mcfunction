
#> switch:maps/survival/old_japan/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -5942.21 106.46 2078.62 rotated 205.07 -3.08 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Old Japan",subtitle:"Even",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

