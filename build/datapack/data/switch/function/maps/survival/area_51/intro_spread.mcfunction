
#> switch:maps/survival/area_51/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

# With the check on, the server takes a body Cinemalya keeps away from its camera for a player moving too quickly
gamerule minecraft:player_movement_check false
execute in switch:game positioned 46.9 105.29 2056.55 rotated 145.4 -2.02 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Area 51",subtitle:"Jugou2, Stoupy, TheFRcRaZy",particle:"minecraft:glow",voice_groups_of:12,voice_groups_from:16}}
posteffect add @a[tag=!detached] switch:intro/bars
tag @a[tag=!detached] add switch.in_map_intro

