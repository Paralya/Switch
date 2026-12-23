
#> switch:competitive/ceremony/show_2/step_126
#
# @within	switch:competitive/ceremony/show_2/tick
#

execute in switch:game if data storage switch:competitive podium[0] run fill -1 122 -2033 1 122 -2031 blue_ice
scoreboard players add #finale_step switch.data 1

