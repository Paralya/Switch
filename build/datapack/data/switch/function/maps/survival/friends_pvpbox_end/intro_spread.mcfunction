
#> switch:maps/survival/friends_pvpbox_end/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 42.52 113.62 4065.88 rotated 204.05 3.63 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"FriendsCube PvPbox End",subtitle:"Jugou2",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

