
#> switch:competitive/ceremony/show_3/step_122
#
# @within	switch:competitive/ceremony/show_3/tick
#

execute in switch:competitive if data storage switch:competitive podium[0] run fill -1 114 -33 1 114 -31 blue_ice
execute in switch:competitive if data storage switch:competitive podium[1] run fill -5 113 -33 -3 113 -31 blue_ice
scoreboard players add #finale_step switch.data 1

