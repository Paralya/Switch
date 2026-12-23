
#> switch:competitive/ceremony/stage/tick
#
# @executed	in switch:game
#
# @within	switch:competitive/ceremony/main [ in switch:game ]
#

execute if score #finale_left switch.data matches 1.. run function switch:competitive/ceremony/stage/climb
execute if score #gild_left switch.data matches 1.. run function switch:competitive/ceremony/stage/gild

