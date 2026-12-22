
#> switch:maps/survival/paralya_lobby/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -9857.13 193.64 -5863.06 rotated 128.04 9.7 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Paralya Lobby",subtitle:"MLyshu, Jugou2, Stoupy",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

