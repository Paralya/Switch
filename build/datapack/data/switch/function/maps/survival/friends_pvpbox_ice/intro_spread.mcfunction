
#> switch:maps/survival/friends_pvpbox_ice/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 4012.23 123.22 4043.81 rotated 247.65 10.96 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"FriendsCube PvPbox Ice",subtitle:"Jugou2",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

