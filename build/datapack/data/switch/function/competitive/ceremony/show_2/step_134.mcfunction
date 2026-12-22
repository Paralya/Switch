
#> switch:competitive/ceremony/show_2/step_134
#
# @within	switch:competitive/ceremony/show_2/tick
#

execute in switch:competitive if data storage switch:competitive podium[0] run fill -1 124 -33 1 124 -31 blue_ice
scoreboard players add #finale_step switch.data 1

