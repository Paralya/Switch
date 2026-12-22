
#> switch:competitive/ceremony/show_3/step_49
#
# @within	switch:competitive/ceremony/show_3/tick
#

execute in switch:competitive if data storage switch:competitive podium[0] run fill -1 108 -33 1 108 -31 blue_ice
execute in switch:competitive if data storage switch:competitive podium[1] run fill -5 107 -33 -3 107 -31 blue_ice
execute in switch:competitive if data storage switch:competitive podium[2] run fill 3 106 -33 5 106 -31 blue_ice
scoreboard players add #finale_step switch.data 1

