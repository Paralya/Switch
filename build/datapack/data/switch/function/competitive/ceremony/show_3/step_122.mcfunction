
#> switch:competitive/ceremony/show_3/step_122
#
# @within	switch:competitive/ceremony/show_3/tick
#

execute in switch:game if data storage switch:competitive podium[0] run fill -1 114 -2033 1 114 -2031 blue_ice
execute in switch:game if data storage switch:competitive podium[1] run fill -5 113 -2033 -3 113 -2031 blue_ice
scoreboard players add #finale_step switch.data 1

