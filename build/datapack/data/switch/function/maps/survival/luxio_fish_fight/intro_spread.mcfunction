
#> switch:maps/survival/luxio_fish_fight/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -9987.86 126.63 -11980.72 rotated 295.73 16.32 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Fish Fight Island",subtitle:"Luxio",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

