
#> switch:competitive/ceremony/show_3/step_185
#
# @within	switch:competitive/ceremony/show_3/tick
#

execute in switch:competitive if data storage switch:competitive podium[0] run fill -1 119 -33 1 119 -31 blue_ice
scoreboard players add #finale_step switch.data 1

