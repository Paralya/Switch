
#> switch:maps/survival/jn_one_in_the_chamber_1/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -9930.38 109.03 10074.15 rotated 154.38 5.85 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Multi-biomes Boxes 1",subtitle:"JustNoob",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

