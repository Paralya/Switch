
#> switch:competitive/ceremony/show_2/step_78
#
# @within	switch:competitive/ceremony/show_2/tick
#

execute in switch:game if data storage switch:competitive podium[0] run fill -1 118 -2033 1 118 -2031 blue_ice
execute in switch:game if data storage switch:competitive podium[1] run fill -5 117 -2033 -3 117 -2031 blue_ice
scoreboard players add #finale_step switch.data 1

