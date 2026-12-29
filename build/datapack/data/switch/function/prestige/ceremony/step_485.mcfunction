
#> switch:prestige/ceremony/step_485
#
# @within	switch:prestige/ceremony/tick
#

tag @e[type=item_display,tag=switch.prestige.camera] remove switch.prestige.camera
tag @e[type=item_display,tag=switch.prestige.shot_3] add switch.prestige.camera

scoreboard players add #ceremony_step switch.data 1

