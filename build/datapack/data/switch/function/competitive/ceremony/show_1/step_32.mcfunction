
#> switch:competitive/ceremony/show_1/step_32
#
# @within	switch:competitive/ceremony/show_1/tick
#

execute in switch:competitive if data storage switch:competitive podium[0] run fill -1 105 -33 1 105 -31 blue_ice
scoreboard players add #finale_step switch.data 1

