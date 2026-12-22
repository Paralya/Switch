
#> switch:maps/survival/traitor_original/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 2066.0 122.2 2033.79 rotated -56.61 8.9 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Traitor Original",subtitle:"Stoupy, Luxio, Jugou2, etc. (Paralya)",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

