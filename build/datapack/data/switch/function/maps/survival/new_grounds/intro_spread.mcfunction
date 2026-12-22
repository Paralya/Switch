
#> switch:maps/survival/new_grounds/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -5934.44 118.22 62.48 rotated 128.08 19.39 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"New Grounds",subtitle:"Unknown",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

