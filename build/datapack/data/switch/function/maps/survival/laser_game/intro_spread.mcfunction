
#> switch:maps/survival/laser_game/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 2017.62 111.36 -1981.66 rotated -31.98 9.81 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"LaserGame51 (2010 IRL)",subtitle:"Stoupy, Ikinox",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

