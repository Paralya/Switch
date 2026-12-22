
#> switch:competitive/ceremony/show_1/step_68
#
# @within	switch:competitive/ceremony/show_1/tick
#

execute in switch:competitive if data storage switch:competitive podium[0] run fill -1 122 -33 1 122 -31 blue_ice
scoreboard players add #finale_step switch.data 1

