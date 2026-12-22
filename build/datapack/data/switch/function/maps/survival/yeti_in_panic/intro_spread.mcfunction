
#> switch:maps/survival/yeti_in_panic/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 4003.67 119.48 -11946.69 rotated 239.07 6.47 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Yeti in Panic",subtitle:"TreekoZ, Arti, Chara",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

