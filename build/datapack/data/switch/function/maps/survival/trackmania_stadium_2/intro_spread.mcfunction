
#> switch:maps/survival/trackmania_stadium_2/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 4392.24 175.88 6147.97 rotated 74.93 35.09 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Trackmania Stadium 2",subtitle:"Stoupy",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

