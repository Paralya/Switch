
#> switch:maps/survival/jn_sakura_pvpbox/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -5921.36 118.46 10084.61 rotated 143.55 18.3 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Sakura PVP Box",subtitle:"JustNoob",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

