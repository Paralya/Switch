
#> switch:competitive/ceremony/show_3/step_35
#
# @within	switch:competitive/ceremony/show_3/tick
#

execute in switch:competitive if data storage switch:competitive podium[0] run fill -1 105 -33 1 105 -31 blue_ice
execute in switch:competitive if data storage switch:competitive podium[1] run fill -5 104 -33 -3 104 -31 blue_ice
execute in switch:competitive if data storage switch:competitive podium[2] run fill 3 103 -33 5 103 -31 blue_ice
scoreboard players add #finale_step switch.data 1

