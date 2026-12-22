
#> switch:maps/survival/friends_oneforall/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 4004.36 119.48 -1990.87 rotated 306.36 24.97 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"FriendsCube OneForAll",subtitle:"AirDox, TheFRcRaZy",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

