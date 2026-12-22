
#> switch:competitive/ceremony/stage/tick
#
# @executed	in switch:competitive
#
# @within	switch:competitive/ceremony/main [ in switch:competitive ]
#

execute if score #finale_left switch.data matches 1.. run function switch:competitive/ceremony/stage/climb
execute if score #gild_left switch.data matches 1.. run function switch:competitive/ceremony/stage/gild

