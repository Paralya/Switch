
#> switch:competitive/ceremony/stage/gild
#
# @executed	in switch:competitive
#
# @within	switch:competitive/ceremony/stage/tick
#

scoreboard players remove #gild_left switch.data 1
scoreboard players operation #gild_y switch.data = #gild_floor switch.data
execute store result storage switch:competitive finale.y int 1 run scoreboard players operation #gild_y switch.data += #gild_left switch.data
function switch:competitive/ceremony/stage/gild_layer with storage switch:competitive finale

