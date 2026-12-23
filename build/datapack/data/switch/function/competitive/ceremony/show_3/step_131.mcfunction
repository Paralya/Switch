
#> switch:competitive/ceremony/show_3/step_131
#
# @within	switch:competitive/ceremony/show_3/tick
#

execute in switch:game if data storage switch:competitive podium[0] run fill -1 116 -2033 1 116 -2031 blue_ice
execute in switch:game if data storage switch:competitive podium[1] run fill -5 115 -2033 -3 115 -2031 blue_ice
scoreboard players add #finale_step switch.data 1

