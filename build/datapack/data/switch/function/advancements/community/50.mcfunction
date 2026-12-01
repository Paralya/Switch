
#> switch:advancements/community/50
#
# @executed	as the player & at current position
#
# @within	advancement switch:community/games_1
#			advancement switch:community/kills_1
#			advancement switch:community/deaths_1
#			advancement switch:community/wins_1
#			advancement switch:community/hours_1
#			advancement switch:community/advancements_1
#			advancement switch:community/ratings_1
#			advancement switch:community/players_1
#			advancement switch:community/online_record_1
#			advancement switch:community/winners_1
#			advancement switch:community/jumpers_1
#			advancement switch:community/world_tour_1
#			advancement switch:community/sapphires_spent_1
#

scoreboard players set #add_override switch.money 50
function switch:engine/add_money
function switch:stats/util_update_player
function switch:advancements/update_percentages

