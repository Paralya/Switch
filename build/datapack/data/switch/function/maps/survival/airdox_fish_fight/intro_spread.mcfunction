
#> switch:maps/survival/airdox_fish_fight/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned 111.0 119.97 -11913.27 rotated 100.1 -33.23 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Dinosaur Volcano",subtitle:"AirDox",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

