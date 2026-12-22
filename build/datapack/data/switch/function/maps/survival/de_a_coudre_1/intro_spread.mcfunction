
#> switch:maps/survival/de_a_coudre_1/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 4043.46 174.26 -5964.26 rotated 145.0 75.14 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Dé à coudre 1",subtitle:"Stoupy, Jugou2",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

