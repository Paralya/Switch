
#> switch:maps/survival/glassrunner/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -3746.75 138.64 -1762.35 rotated 12.58 56.33 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Glassrunner",subtitle:"AirDox",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

