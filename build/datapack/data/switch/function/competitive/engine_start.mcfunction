
#> switch:competitive/engine_start
#
# @within	switch:engine/start
#

execute if score #state switch.competitive matches 2 run return run function switch:competitive/intermission
scoreboard players set #engine_state switch.data 1
function switch:competitive/palace/settle
function switch:competitive/gather

