
#> switch:maps/survival/stardust_pvp_zone/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -3886.09 176.66 -9798.2 rotated 208.95 28.43 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Stardust PVP Zone",subtitle:"Cala (Paralya)",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

