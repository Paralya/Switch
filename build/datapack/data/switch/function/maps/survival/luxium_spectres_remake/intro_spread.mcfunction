
#> switch:maps/survival/luxium_spectres_remake/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -9902.49 143.41 4069.19 rotated 105.36 16.57 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Luxium Spectres Remake",subtitle:"Luxio",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

