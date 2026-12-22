
#> switch:maps/survival/old_japan_apocalypse/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 4066.12 113.57 10020.79 rotated 34.07 3.87 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Old Japan Apocalypse",subtitle:"Stoupy, Even",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

