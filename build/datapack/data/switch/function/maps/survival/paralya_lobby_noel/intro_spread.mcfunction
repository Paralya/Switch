
#> switch:maps/survival/paralya_lobby_noel/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -1846.88 204.86 6096.92 rotated 76.71 9.64 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Paralya Lobby Noel",subtitle:"Jugou2",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

