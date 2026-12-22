
#> switch:maps/survival/minigolf/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 10082.24 187.51 8068.68 rotated 270.23 90.0 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Minigolf",subtitle:"Remelta, Fhara",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

