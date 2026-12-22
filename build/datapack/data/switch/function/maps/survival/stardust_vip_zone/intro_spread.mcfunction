
#> switch:maps/survival/stardust_vip_zone/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 56.85 118.73 -9983.2 rotated 29.24 14.46 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Stardust VIP Zone",subtitle:"Stoupy, Jugou2",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

