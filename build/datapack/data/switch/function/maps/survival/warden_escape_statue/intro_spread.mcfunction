
#> switch:maps/survival/warden_escape_statue/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 17.77 136.85 8078.56 rotated 239.72 -1.32 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Warden Escape Statue",subtitle:"?, Oraclette, math730 (Survisland)",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

