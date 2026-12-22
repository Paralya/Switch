
#> switch:maps/survival/friends_cube_jump/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 4023.97 101.24 4.81 rotated 43.17 -61.65 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"FriendsCube Jump",subtitle:"Stoupy",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

