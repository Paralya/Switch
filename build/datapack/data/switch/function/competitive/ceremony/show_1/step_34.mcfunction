
#> switch:competitive/ceremony/show_1/step_34
#
# @within	switch:competitive/ceremony/show_1/tick
#

execute in switch:competitive if data storage switch:competitive podium[0] run fill -1 106 -33 1 106 -31 blue_ice
scoreboard players add #finale_step switch.data 1

