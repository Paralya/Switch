
#> switch:maps/survival/ancienne_egypte_2013/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

# No selector finds a camera whose chunk is still loading, so it stays loaded until the flight takes off
execute in switch:game run forceload add 6022 10029
schedule function switch:maps/survival/ancienne_egypte_2013/release_camera 195t

# With the check on, the server takes a body Cinemalya keeps away from its camera for a player moving too quickly
gamerule minecraft:player_movement_check false

# The title is silent: the intro card still hides it when it appears, and has its own hit
execute in switch:game positioned 6022.53 146.68 10029.9 rotated 322.78 24.89 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Ancienne Egypte 2013",subtitle:"Farrel, Snowa, Jowjow (Rebuilt by Stoupy, Shazin, Thitanas)",sound:"minecraft:intentionally_empty",particle:"minecraft:glow",voice_groups_of:12,voice_groups_from:16}}
posteffect add @a[tag=!detached] switch:intro/bars
tag @a[tag=!detached] add switch.in_map_intro

