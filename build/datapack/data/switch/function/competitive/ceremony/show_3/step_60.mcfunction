
#> switch:competitive/ceremony/show_3/step_60
#
# @within	switch:competitive/ceremony/show_3/tick
#

execute in switch:competitive if data storage switch:competitive podium[0] run fill -1 110 -33 1 110 -31 blue_ice
execute in switch:competitive if data storage switch:competitive podium[1] run fill -5 109 -33 -3 109 -31 blue_ice
execute in switch:competitive if data storage switch:competitive podium[2] run fill 3 108 -33 5 108 -31 blue_ice
scoreboard players add #finale_step switch.data 1

