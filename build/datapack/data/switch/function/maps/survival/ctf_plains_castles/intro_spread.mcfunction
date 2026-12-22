
#> switch:maps/survival/ctf_plains_castles/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -11888.37 135.34 -3829.38 rotated 225.25 14.09 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Plains Castle",subtitle:"Empire War Network",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

