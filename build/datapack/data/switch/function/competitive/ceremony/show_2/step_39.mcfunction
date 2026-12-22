
#> switch:competitive/ceremony/show_2/step_39
#
# @within	switch:competitive/ceremony/show_2/tick
#

execute in switch:competitive if data storage switch:competitive podium[0] run fill -1 107 -33 1 107 -31 blue_ice
execute in switch:competitive if data storage switch:competitive podium[1] run fill -5 106 -33 -3 106 -31 blue_ice
scoreboard players add #finale_step switch.data 1

