
#> switch:advancements/community/350
#
# @executed	as the player & at current position
#
# @within	advancement switch:community/games_7
#			advancement switch:community/kills_7
#			advancement switch:community/deaths_7
#			advancement switch:community/wins_7
#			advancement switch:community/hours_7
#			advancement switch:community/advancements_7
#			advancement switch:community/ratings_7
#			advancement switch:community/players_7
#			advancement switch:community/online_record_7
#			advancement switch:community/winners_7
#			advancement switch:community/jumpers_7
#			advancement switch:community/sapphires_spent_7
#

scoreboard players set #add_override switch.money 350
function switch:engine/add_money
function switch:stats/util_update_player
function switch:advancements/update_percentages

