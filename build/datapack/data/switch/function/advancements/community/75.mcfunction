
#> switch:advancements/community/75
#
# @executed	as the player & at current position
#
# @within	advancement switch:community/games_2
#			advancement switch:community/kills_2
#			advancement switch:community/deaths_2
#			advancement switch:community/wins_2
#			advancement switch:community/hours_2
#			advancement switch:community/advancements_2
#			advancement switch:community/ratings_2
#			advancement switch:community/players_2
#			advancement switch:community/online_record_2
#			advancement switch:community/winners_2
#			advancement switch:community/jumpers_2
#			advancement switch:community/world_tour_2
#			advancement switch:community/sapphires_spent_2
#

scoreboard players set #add_override switch.money 75
function switch:engine/add_money
function switch:stats/util_update_player
function switch:advancements/update_percentages

