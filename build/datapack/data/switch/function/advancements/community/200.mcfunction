
#> switch:advancements/community/200
#
# @executed	as the player & at current position
#
# @within	advancement switch:community/games_5
#			advancement switch:community/kills_5
#			advancement switch:community/deaths_5
#			advancement switch:community/wins_5
#			advancement switch:community/hours_5
#			advancement switch:community/advancements_5
#			advancement switch:community/ratings_5
#			advancement switch:community/players_5
#			advancement switch:community/online_record_5
#			advancement switch:community/winners_5
#			advancement switch:community/jumpers_5
#			advancement switch:community/world_tour_5
#			advancement switch:community/sapphires_spent_5
#

scoreboard players set #add_override switch.money 200
function switch:engine/add_money
function switch:stats/util_update_player
function switch:advancements/update_percentages

