
#> switch:maps/survival/paralya_uhc_lobbies/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -9972.67 153.62 -3939.72 rotated 237.16 11.62 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Paralya UHC Lobbies",subtitle:"Unknown, Stoupy",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

