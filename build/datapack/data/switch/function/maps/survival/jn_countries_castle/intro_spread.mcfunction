
#> switch:maps/survival/jn_countries_castle/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -1966.1 123.77 10105.73 rotated 207.59 19.45 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Countries Castle",subtitle:"JustNoob",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

