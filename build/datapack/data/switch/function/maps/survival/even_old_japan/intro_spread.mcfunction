
#> switch:maps/survival/even_old_japan/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 12054.95 105.4 -11978.09 rotated 16.36 -5.44 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Old Japan",subtitle:"Even",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

