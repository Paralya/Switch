
#> switch:advancements/community/150
#
# @executed	as the player & at current position
#
# @within	advancement switch:community/games_4
#			advancement switch:community/kills_4
#			advancement switch:community/deaths_4
#			advancement switch:community/wins_4
#			advancement switch:community/hours_4
#			advancement switch:community/advancements_4
#			advancement switch:community/ratings_4
#			advancement switch:community/players_4
#			advancement switch:community/online_record_4
#			advancement switch:community/winners_4
#			advancement switch:community/jumpers_4
#			advancement switch:community/world_tour_4
#			advancement switch:community/sapphires_spent_4
#

scoreboard players set #add_override switch.money 150
function switch:engine/add_money
function switch:stats/util_update_player
function switch:advancements/update_percentages

