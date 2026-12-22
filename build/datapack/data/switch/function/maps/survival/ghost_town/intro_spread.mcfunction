
#> switch:maps/survival/ghost_town/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -5987.55 112.27 6034.3 rotated -120.51 1.25 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Ghost Town",subtitle:"FanSarwet46",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

