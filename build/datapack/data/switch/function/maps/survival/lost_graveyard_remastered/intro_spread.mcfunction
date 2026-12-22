
#> switch:maps/survival/lost_graveyard_remastered/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 2007.08 118.02 10045.68 rotated -65.84 5.08 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Lost Graveyard Remastered",subtitle:"Stoupy, Rizdeau, Lawtank, TreekoZ, ShoupZ",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

