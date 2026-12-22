
#> switch:maps/survival/ctf_flowers/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -11929.15 139.94 -7973.45 rotated 291.34 14.09 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Fairy Garden",subtitle:"JeSuisMister, Zougly, Maxmos",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

