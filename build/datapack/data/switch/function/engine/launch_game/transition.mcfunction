
#> switch:engine/launch_game/transition
#
# @within	switch:engine/launch_game/main
#			switch:engine/launch_game/resolve_group
#			switch:competitive/reveal/winner/step_71
#			switch:competitive/objects/coup/end
#

function switch:engine/launch_game/intro/start with storage switch:main
scoreboard players set #intro_launch switch.data 1
function switch:maps/preload/main

