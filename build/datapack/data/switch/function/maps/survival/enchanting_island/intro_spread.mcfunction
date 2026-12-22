
#> switch:maps/survival/enchanting_island/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 4061.03 139.35 -3984.57 rotated 64.78 27.65 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Enchanting Island",subtitle:"Stoupy, ?",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

