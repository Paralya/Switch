
#> switch:competitive/ceremony/show_1/step_51
#
# @within	switch:competitive/ceremony/show_1/tick
#

execute in switch:game if data storage switch:competitive podium[0] run fill -1 114 -2033 1 114 -2031 blue_ice
scoreboard players add #finale_step switch.data 1

