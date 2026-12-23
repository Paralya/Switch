
#> switch:competitive/ceremony/show_3/step_199
#
# @within	switch:competitive/ceremony/show_3/tick
#

execute in switch:game if data storage switch:competitive podium[0] run fill -1 123 -2033 1 123 -2031 blue_ice
scoreboard players add #finale_step switch.data 1

