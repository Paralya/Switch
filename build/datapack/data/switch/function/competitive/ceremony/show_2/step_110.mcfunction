
#> switch:competitive/ceremony/show_2/step_110
#
# @within	switch:competitive/ceremony/show_2/tick
#

tag @e[type=item_display,tag=switch.finale.camera] remove switch.finale.camera
tag @e[type=item_display,tag=switch.finale.shot_3] add switch.finale.camera

scoreboard players add #finale_step switch.data 1

