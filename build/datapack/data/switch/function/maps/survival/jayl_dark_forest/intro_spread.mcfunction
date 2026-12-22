
#> switch:maps/survival/jayl_dark_forest/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 6158.12 160.42 4106.9 rotated 115.8 14.32 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Jayl Dark Forest",subtitle:"JxyL, Stoupy",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

