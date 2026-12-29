
#> switch:maps/survival/gg_volcano/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

# No selector finds a camera whose chunk is still loading, so it stays loaded until the flight takes off
execute in switch:game run forceload add 10126 8041
schedule function switch:maps/survival/gg_volcano/release_camera 195t

# With the check on, the server takes a body Cinemalya keeps away from its camera for a player moving too quickly
gamerule minecraft:player_movement_check false

# The title is silent: the intro card still hides it when it appears, and has its own hit
execute in switch:game positioned 10126.4 106.2 8041.21 rotated -129.68 8.56 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Volcany-chan",subtitle:"Remelta, Fhara, Oraclette",sound:"minecraft:intentionally_empty",particle:"minecraft:glow",voice_groups_of:12,voice_groups_from:16}}
posteffect add @a[tag=!detached] switch:intro/bars
tag @a[tag=!detached] add switch.in_map_intro

