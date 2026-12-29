
#> switch:prestige/ceremony/step_356
#
# @within	switch:prestige/ceremony/tick
#

tag @e[type=item_display,tag=switch.prestige.camera] remove switch.prestige.camera
tag @e[type=item_display,tag=switch.prestige.shot_2] add switch.prestige.camera

scoreboard players add #ceremony_step switch.data 1

