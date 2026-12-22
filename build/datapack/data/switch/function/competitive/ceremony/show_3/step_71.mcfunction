
#> switch:competitive/ceremony/show_3/step_71
#
# @within	switch:competitive/ceremony/show_3/tick
#

execute in switch:competitive if data storage switch:competitive podium[0] run fill -1 111 -33 1 111 -31 blue_ice
execute in switch:competitive if data storage switch:competitive podium[1] run fill -5 110 -33 -3 110 -31 blue_ice
execute in switch:competitive if data storage switch:competitive podium[2] run fill 3 109 -33 5 109 -31 blue_ice
scoreboard players add #finale_step switch.data 1

