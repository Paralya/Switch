
#> switch:modes/call_of_duty/maps/underground/intro
#
# @within	switch:modes/call_of_duty/intro
#

# With the check on, the server takes a body Cinemalya keeps away from its camera for a player moving too quickly
gamerule minecraft:player_movement_check false

# The title is silent: the intro card still hides it when it appears, and has its own hit
execute in mgs:multiplayer positioned 317 96 5073 rotated 56 28 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Underground",subtitle:"Modern Warfare 3 | Charlie_0014, Snail_5_, SuperBen4, MoistMayonnaise",sound:"minecraft:intentionally_empty",particle:"minecraft:glow",voice_groups_of:12,voice_groups_from:16}}
posteffect add @a[tag=!detached] switch:intro/bars
tag @a[tag=!detached] add switch.in_map_intro

