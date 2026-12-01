
#> switch:advancements/community/100
#
# @executed	as the player & at current position
#
# @within	advancement switch:community/games_3
#			advancement switch:community/kills_3
#			advancement switch:community/deaths_3
#			advancement switch:community/wins_3
#			advancement switch:community/hours_3
#			advancement switch:community/advancements_3
#			advancement switch:community/ratings_3
#			advancement switch:community/players_3
#			advancement switch:community/online_record_3
#			advancement switch:community/winners_3
#			advancement switch:community/jumpers_3
#			advancement switch:community/world_tour_3
#			advancement switch:community/sapphires_spent_3
#

scoreboard players set #add_override switch.money 100
function switch:engine/add_money
function switch:stats/util_update_player
function switch:advancements/update_percentages

