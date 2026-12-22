
#> switch:maps/survival/ancienne_egypte_2013/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 6022.53 146.68 10029.9 rotated 322.78 24.89 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Ancienne Egypte 2013",subtitle:"Farrel, Snowa, Jowjow (Rebuilt by Stoupy, Shazin, Thitanas)",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

