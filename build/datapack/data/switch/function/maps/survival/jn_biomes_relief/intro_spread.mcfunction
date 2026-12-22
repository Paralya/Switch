
#> switch:maps/survival/jn_biomes_relief/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -9840.12 139.15 6032.1 rotated 57.56 11.13 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Biomes Relief",subtitle:"Cala (JustNoob)",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

