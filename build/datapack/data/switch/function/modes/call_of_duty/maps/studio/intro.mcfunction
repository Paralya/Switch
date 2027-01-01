
#> switch:modes/call_of_duty/maps/studio/intro
#
# @within	switch:modes/call_of_duty/intro
#

# With the check on, the server takes a body Cinemalya keeps away from its camera for a player moving too quickly
gamerule minecraft:player_movement_check false

# The title is silent: the intro card still hides it when it appears, and has its own hit
execute in mgs:multiplayer positioned 250 114 8070 rotated -41 27 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Studio",subtitle:"Black Ops II | Patrickdemooij9, Candycane8",sound:"minecraft:intentionally_empty",particle:"minecraft:glow",voice_groups_of:12,voice_groups_from:16}}
posteffect add @a[tag=!detached] switch:intro/bars
tag @a[tag=!detached] add switch.in_map_intro

