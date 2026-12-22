
#> switch:competitive/ceremony/show_3/step_56
#
# @within	switch:competitive/ceremony/show_3/tick
#

execute in switch:competitive if data storage switch:competitive podium[0] run fill -1 109 -33 1 109 -31 blue_ice
execute in switch:competitive if data storage switch:competitive podium[1] run fill -5 108 -33 -3 108 -31 blue_ice
execute in switch:competitive if data storage switch:competitive podium[2] run fill 3 107 -33 5 107 -31 blue_ice
scoreboard players add #finale_step switch.data 1

