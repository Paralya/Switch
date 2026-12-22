
#> switch:maps/survival/ctf_forest_castles/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -11980.65 133.9 -11928.52 rotated 328.43 21.35 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Forest Castle",subtitle:"Stolen_capes, Ace_Unhacked",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

