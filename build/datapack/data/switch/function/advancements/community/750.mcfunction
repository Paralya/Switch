
#> switch:advancements/community/750
#
# @executed	as the player & at current position
#
# @within	advancement switch:community/kills_9
#			advancement switch:community/online_record_9
#			advancement switch:community/jumpers_9
#			advancement switch:community/sapphires_spent_9
#			advancement switch:community/sapphires_spent_10
#			advancement switch:community/sapphires_spent_11
#			advancement switch:community/sapphires_spent_12
#			advancement switch:community/sapphires_spent_13
#			advancement switch:community/sapphires_spent_14
#

scoreboard players set #add_override switch.money 750
function switch:engine/add_money
function switch:stats/util_update_player
function switch:advancements/update_percentages

