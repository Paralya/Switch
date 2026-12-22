
#> switch:competitive/ceremony/clean
#
# @within	switch:engine/stop
#			switch:competitive/ceremony/show_1/step_374
#			switch:competitive/ceremony/show_2/step_443
#			switch:competitive/ceremony/show_3/step_512
#

scoreboard players set #finale_active switch.data 0
execute as @a[tag=switch.competitive.viewer] run function switch:competitive/ceremony/leave
execute in switch:competitive run function switch:competitive/ceremony/stage/clear

