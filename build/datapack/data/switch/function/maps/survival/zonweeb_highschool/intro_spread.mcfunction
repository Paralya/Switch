
#> switch:maps/survival/zonweeb_highschool/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -5884.9 109.14 -7883.89 rotated 72.04 -9.97 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"A Japanese High School",subtitle:"Minami310, ComputerGraphics, Stoupy",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

