
#> switch:competitive/ceremony/show_3/step_115
#
# @within	switch:competitive/ceremony/show_3/tick
#

execute in switch:game if data storage switch:competitive podium[0] run fill -1 113 -2033 1 113 -2031 blue_ice
execute in switch:game if data storage switch:competitive podium[1] run fill -5 112 -2033 -3 112 -2031 blue_ice
scoreboard players add #finale_step switch.data 1

