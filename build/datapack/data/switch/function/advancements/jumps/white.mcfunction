
#> switch:advancements/jumps/white
#
# @executed	as the player & at current position
#
# @within	advancement switch:visible/jump_white
#

scoreboard players set #add_override switch.money 123
function switch:engine/add_money
function switch:stats/util_update_player
function switch:advancements/update_percentages

function switch:community/count_jumper

