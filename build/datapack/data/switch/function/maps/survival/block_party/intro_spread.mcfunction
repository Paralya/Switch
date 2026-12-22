
#> switch:maps/survival/block_party/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 4036.05 43.21 -9921.27 rotated 249.32 2.55 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Block Party",subtitle:"👉 You 👈",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

