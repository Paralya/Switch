
#> switch:advancements/community/500
#
# @executed	as the player & at current position
#
# @within	advancement switch:community/games_8
#			advancement switch:community/kills_8
#			advancement switch:community/deaths_8
#			advancement switch:community/wins_8
#			advancement switch:community/hours_8
#			advancement switch:community/advancements_8
#			advancement switch:community/ratings_8
#			advancement switch:community/players_8
#			advancement switch:community/online_record_8
#			advancement switch:community/winners_8
#			advancement switch:community/jumpers_8
#			advancement switch:community/sapphires_spent_8
#

scoreboard players set #add_override switch.money 500
function switch:engine/add_money
function switch:stats/util_update_player
function switch:advancements/update_percentages

