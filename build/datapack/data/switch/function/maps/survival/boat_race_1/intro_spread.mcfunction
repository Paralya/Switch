
#> switch:maps/survival/boat_race_1/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 244.61 205.14 -3944.27 rotated 46.89 33.85 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"FriendsCube Boat Race",subtitle:"Stoupy, TheFRcRaZy, Jugou2",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

