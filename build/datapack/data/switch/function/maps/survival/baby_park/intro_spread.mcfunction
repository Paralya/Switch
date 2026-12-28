
#> switch:maps/survival/baby_park/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

# With the check on, the server takes a body Cinemalya keeps away from its camera for a player moving too quickly
gamerule minecraft:player_movement_check false
execute in switch:game positioned -3847.02 132.38 103.62 rotated 90.4 1.11 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Baby Park",subtitle:"Flamingosaurus & co",particle:"minecraft:glow",voice_groups_of:12,voice_groups_from:16}}
posteffect add @a[tag=!detached] switch:intro/bars
tag @a[tag=!detached] add switch.in_map_intro

