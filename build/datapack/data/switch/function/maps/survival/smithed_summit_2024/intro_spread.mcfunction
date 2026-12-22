
#> switch:maps/survival/smithed_summit_2024/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 6272.08 168.66 8353.6 rotated -11.32 -16.09 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Smithed Summit 2024",subtitle:"Smithed Community",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

