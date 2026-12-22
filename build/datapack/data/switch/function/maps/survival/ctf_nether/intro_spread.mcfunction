
#> switch:maps/survival/ctf_nether/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -11943.62 157.56 -9795.46 rotated 221.45 15.91 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Fiery Wastes",subtitle:"JeSuisMister, Zougly, Maxmos",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

