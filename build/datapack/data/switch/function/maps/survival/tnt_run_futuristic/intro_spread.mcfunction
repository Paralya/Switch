
#> switch:maps/survival/tnt_run_futuristic/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 1992.51 136.29 -9938.91 rotated 222.34 9.07 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"TNT Run Futuristic",subtitle:"Stoupy, Jugou2",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

